locals {

 rg_name= lower(format("rg-%s-%s-%s", var.company, var.environment, var.landing_zone))

 kv_name= lower(format("kv-%s-%s-%s", var.company, var.environment, var.landing_zone))

 kv_lock_name= lower(format("kv-lock-%s-%s-%s", var.company, var.environment, var.landing_zone))

 law_name= lower(format("law-%s-%s-%s", var.company, var.environment, var.landing_zone))

 budget_name = lower(format("budget-%s-%s-%s", var.company, var.environment, var.landing_zone))

}

