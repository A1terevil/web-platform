<template>
    <div class="chart-page">
      <h2 style="text-align: center; margin-bottom: 20px">数据统计分析</h2>
  
      <div class="chart-container">
        <!-- 柱状图：各试卷得分情况 -->
        <div class="chart-box">
          <div ref="barChart" style="width: 100%; height: 400px"></div>
        </div>
  
        <!-- 饼图：成绩分布统计 -->
        <div class="chart-box">
          <div ref="pieChart" style="width: 100%; height: 400px"></div>
        </div>
      </div>
    </div>
  </template>
  
  <script>
  import * as echarts from "echarts";
  
  export default {
    name: "ExamAnalysis",
    data() {
      return {
        dataList: [],
      };
    },
    mounted() {
      this.loadData();
    },
    methods: {
      async loadData() {
        try {
          const params = {
            page: 1,
            limit: 1000,
            sort: "id",
          };
          const { data } = await this.$http({
            url: "examrecord/page",
            method: "get",
            params: params,
          });
          
          if (data && data.code === 0) {
            this.dataList = data.data.list;
            this.renderCharts();
          }
        } catch (error) {
          console.error("数据加载失败:", error);
        }
      },
  
      renderCharts() {
        if (!this.dataList || this.dataList.length === 0) return;
  
        // 处理数据：按试卷分组计算平均分
        const examStats = {};
        this.dataList.forEach((item) => {
          if (!examStats[item.exampaperName]) {
            examStats[item.exampaperName] = {
              totalScore: 0,
              count: 0,
              fullScore: item.exampaperDate,
            };
          }
          examStats[item.exampaperName].totalScore += item.totalScore;
          examStats[item.exampaperName].count++;
        });
  
        // 准备柱状图数据
        const barChartData = {
          examNames: [],
          avgScores: [],
          fullScores: [],
        };
  
        Object.keys(examStats).forEach((name) => {
          barChartData.examNames.push(name);
          barChartData.avgScores.push(
            (examStats[name].totalScore / examStats[name].count).toFixed(1)
          );
          barChartData.fullScores.push(examStats[name].fullScore);
        });
  
        // 准备饼图数据（成绩分段统计）
        const scoreRanges = [
          { min: 16, max: 100, label: "16-100分", color: "#67C23A" },
          { min: 11, max: 15, label: "11-15分", color: "#409EFF" },
          { min: 6, max: 10, label: "6-10分", color: "#E6A23C" },
          { min: 0, max: 5, label: "0-5分", color: "#F56C6C" },
        ];
  
        const pieChartData = scoreRanges
          .map((range) => {
            const count = this.dataList.filter(
              (item) =>
                item.totalScore >= range.min && item.totalScore <= range.max
            ).length;
            return {
              value: count,
              name: range.label,
              itemStyle: { color: range.color },
            };
          })
          .filter((item) => item.value > 0);
  
        // 渲染图表
        this.$nextTick(() => {
          this.renderBarChart(barChartData);
          this.renderPieChart(pieChartData);
        });
      },
  
      renderBarChart(chartData) {
        const chartDom = this.$refs.barChart;
        if (!chartDom) return;
        
        const chart = echarts.init(chartDom);
        const option = {
          title: {
            text: "各测评平均成绩对比",
            left: "center",
          },
          tooltip: {
            trigger: "axis",
            formatter: (params) => {
              const data = params[0];
              return `测评: ${data.name}<br/>
                      平均分: ${data.value}分<br/>
                      满分: ${chartData.fullScores[data.dataIndex]}分`;
            },
          },
          legend: {
            data: ["平均分", "满分"],
            top: 30,
          },
          xAxis: {
            type: "category",
            data: chartData.examNames,
            axisLabel: {
              rotate: 30,
              color: "#666",
            },
          },
          yAxis: {
            type: "value",
            name: "分数",
            max: 100,
            axisLabel: {
              formatter: "{value} 分",
            },
          },
          series: [
            {
              name: "平均分",
              type: "bar",
              data: chartData.avgScores,
              itemStyle: {
                color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                  { offset: 0, color: "#83bff6" },
                  { offset: 1, color: "#188df0" },
                ]),
              },
              label: {
                show: true,
                position: "top",
                formatter: "{c}分",
              },
            },
            {
              name: "满分",
              type: "line",
              data: chartData.fullScores,
              symbol: "diamond",
              symbolSize: 10,
              itemStyle: {
                color: "#F56C6C",
              },
              lineStyle: {
                width: 2,
                type: "dashed",
              },
            },
          ],
        };
        chart.setOption(option);
  
        const resizeHandler = () => chart.resize();
        window.addEventListener("resize", resizeHandler);
        this.$once("hook:beforeDestroy", () => {
          window.removeEventListener("resize", resizeHandler);
          chart.dispose();
        });
      },
  
      renderPieChart(chartData) {
        const chartDom = this.$refs.pieChart;
        if (!chartDom) return;
        
        const chart = echarts.init(chartDom);
        const option = {
          title: {
            text: "测评结果分布统计",
            left: "center",
          },
          tooltip: {
            trigger: "item",
            formatter: "{a} <br/>{b}: {c}次 ({d}%)",
          },
          legend: {
            orient: "vertical",
            right: 10,
            top: "center",
            textStyle: {
              color: "#666",
            },
          },
          series: [
            {
              name: "成绩分布",
              type: "pie",
              radius: ["40%", "70%"],
              center: ["40%", "50%"],
              data: chartData,
              emphasis: {
                itemStyle: {
                  shadowBlur: 10,
                  shadowOffsetX: 0,
                  shadowColor: "rgba(0, 0, 0, 0.5)",
                },
              },
              label: {
                show: true,
                formatter: "{b}: {c}次",
              },
              labelLine: {
                show: true,
              },
            },
          ],
        };
        chart.setOption(option);
  
        const resizeHandler = () => chart.resize();
        window.addEventListener("resize", resizeHandler);
        this.$once("hook:beforeDestroy", () => {
          window.removeEventListener("resize", resizeHandler);
          chart.dispose();
        });
      },
    },
  };
  </script>
  
  <style scoped>
  .chart-page {
    padding: 20px;
    background: #f5f7fa;
    min-height: 100vh;
  }
  
  .chart-container {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
  }
  
  .chart-box {
    flex: 1;
    min-width: 400px;
    background: #fff;
    padding: 15px;
    border-radius: 4px;
    box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
  }
  
  @media (max-width: 768px) {
    .chart-box {
      min-width: 100%;
    }
  }
  </style>