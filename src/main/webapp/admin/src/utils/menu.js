const menu = {
    list() {
        return  [
            {
                "backMenu": [
                    {
                        "child": [
                            {
                                "buttons": [
                                    "查看",
                                    "新增",
                                    "修改",
                                    "删除"
                                ],
                                "menu": "公告管理",
                                "menuJump": "列表",
                                "tableName": "gonggao"
                            }
                        ],
                        "menu": "公告管理"
                    },
                    {
                        "child": [
                            {
                                "buttons": [
                                    "查看",
                                    "新增",
                                    "删除",
                                    "修改"
                                ],
                                "menu": "公告类型管理",
                                "menuJump": "列表",
                                "tableName": "dictionaryGonggao"
                            }
                        ],
                        "menu": "公告类型管理"
                    },
                    {
                        "child": [
                            {
                                "buttons": [
                                    "查看",
                                    "新增",
                                    "修改",
                                    "删除"
                                ],
                                "menu": "用户管理",
                                "menuJump": "列表",
                                "tableName": "yonghu"
                            }
                        ],
                        "menu": "用户管理"
                    },
                    {
                        "child": [
                            {
                                "buttons": [
                                    "查看",
                                    "新增",
                                    "修改",
                                    "删除"
                                ],
                                "menu": "医生管理",
                                "menuJump": "列表",
                                "tableName": "zixunshi"
                            },
                            {
                                "buttons": [
                                    "查看",
                                    "修改",
                                    "删除"
                                ],
                                "menu": "医生留言管理",
                                "menuJump": "列表",
                                "tableName": "zixunshiLiuyan"
                            },
                            {
                                "buttons": [
                                    "查看",
                                    "删除"
                                ],
                                "menu": "医生收藏管理",
                                "menuJump": "列表",
                                "tableName": "zixunshiCollection"
                            },
                            {
                                "buttons": [
                                    "订单",
                                    "查看",
                                    "删除"
                                ],
                                "menu": "医生预约管理",
                                "menuJump": "列表",
                                "tableName": "zixunshiOrder"
                            }
                        ],
                        "menu": "医生管理"
                    },
                    {
                        "child": [
                            {
                                "buttons": [
                                    "查看",
                                    "新增",
                                    "修改",
                                    "删除"
                                ],
                                "menu": "量表管理",
                                "menuJump": "列表",
                                "tableName": "exampaper"
                            },
                            {
                                "buttons": [
                                    "查看",
                                    "新增",
                                    "修改",
                                    "删除"
                                ],
                                "menu": "试题管理",
                                "menuJump": "列表",
                                "tableName": "examquestion"
                            }
                        ],
                        "menu": "量表管理"
                    },
                    {
                        "child": [
                            {
                                "buttons": [
                                    "查看",
                                    "批改",
                                    "删除"
                                ],
                                "menu": "测评结果",
                                "menuJump": "列表",
                                "tableName": "examrecord"
                            } ,
                            {
                                "buttons": [
                                ],
                                "menu": "数据统计分析",
                                "menuJump": "列表",
                                "tableName": "examstatias"
                            }
                        ],
                        "menu": "测评管理"
                    },
                    {
                        "child": [
                            {
                                "buttons": [
                                    "查看",
                                    "新增",
                                    "修改",
                                    "删除"
                                ],
                                "menu": "轮播图管理",
                                "menuJump": "列表",
                                "tableName": "config"
                            }
                        ],
                        "menu": "轮播图信息"
                    }
                ],
                "frontMenu": [],
                "hasBackLogin": "是",
                "hasBackRegister": "否",
                "hasFrontLogin": "否",
                "hasFrontRegister": "否",
                "roleName": "管理员",
                "tableName": "users"
            },
            {
                "backMenu": [ 
                    {
                        "child": [
                            {
                                "buttons": [
                                    "查看"
                                ],
                                "menu": "用户管理",
                                "menuJump": "列表",
                                "tableName": "yonghu"
                            }
                        ],
                        "menu": "用户管理"
                    },
                    {
                        "child": [
                            {
                                "buttons": [
                                    "查看",
                                    "修改",
                                    "删除"
                                ],
                                "menu": "医生留言管理",
                                "menuJump": "列表",
                                "tableName": "zixunshiLiuyan"
                            },
                            {
                                "buttons": [
                                    "审核",
                                    "查看"
                                ],
                                "menu": "医生预约管理",
                                "menuJump": "列表",
                                "tableName": "zixunshiOrder"
                            }
                        ],
                        "menu": "医生管理"
                    },
                    {
                        "child": [
                            {
                                "buttons": [
                                    "查看",
                                    "新增",
                                    "修改",
                                    "删除"
                                ],
                                "menu": "量表管理",
                                "menuJump": "列表",
                                "tableName": "exampaper"
                            },
                            {
                                "buttons": [
                                    "查看",
                                    "新增",
                                    "修改",
                                    "删除"
                                ],
                                "menu": "试题管理",
                                "menuJump": "列表",
                                "tableName": "examquestion"
                            }
                        ],
                        "menu": "量表管理"
                    },
                    {
                        "child": [
                            {
                                "buttons": [
                                    "查看",
                                    "批改",
                                    "删除"
                                ],
                                "menu": "测评结果",
                                "menuJump": "列表",
                                "tableName": "examrecord"
                            }
                        ],
                        "menu": "测评管理" 
                    }
                ],
                "frontMenu": [],
                "hasBackLogin": "是",
                "hasBackRegister": "否",
                "hasFrontLogin": "否",
                "hasFrontRegister": "否",
                "roleName": "医生",
                "tableName": "zixunshi"
            } 
        ]
    }
}
export default menu;
