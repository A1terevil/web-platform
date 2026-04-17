const base = {
    get() {
        return {
            url : "http://localhost:8080/qilin/",
            name: "qilin",
            // 退出到首页链接
            indexUrl: 'http://localhost:8080/qilin/front/index.html'
        };
    },
    getProjectName(){
        return {
            projectName: "心理测评系统"
        } 
    }
}
export default base
