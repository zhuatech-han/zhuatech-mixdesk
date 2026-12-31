-- 知华科技（上海如静知华信息科技有限公司） · https://www.zhuatech.cn/ · 商业授权微信 zhuatech / zhuatech2
-- 每张排队单仅登记一辆车，车牌和运单留在受权限保护的队列快照中。
ALTER TABLE q_ticket ADD COLUMN planned_m3 DECIMAL(4,1) NOT NULL CHECK(planned_m3 BETWEEN 0.1 AND 30);
ALTER TABLE q_ticket ADD COLUMN actual_m3 DECIMAL(4,1);
ALTER TABLE q_ticket ADD CONSTRAINT actual_within_plan CHECK(actual_m3 BETWEEN 0.1 AND planned_m3);
-- 预约等待时长以到访日零点和实际取号时间中较晚者为起点。
ALTER TABLE q_ticket ADD COLUMN wait_from BIGINT;
UPDATE q_ticket SET wait_from=issued WHERE wait_from IS NULL;
CREATE INDEX ticket_gate_day ON q_ticket(service_key,visit_day,phase);
