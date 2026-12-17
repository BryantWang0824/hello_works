-- Auto-generated seed. DO NOT EDIT. --
CREATE TABLE IF NOT EXISTS companies (id INT PRIMARY KEY, name TEXT NOT NULL, address TEXT, employee_count INT);
CREATE TABLE IF NOT EXISTS jobs (
  id INT PRIMARY KEY, company_id INT REFERENCES companies(id), title TEXT NOT NULL,
  location TEXT, employment_type TEXT, salary_min INT, salary_max INT,
  description TEXT, requirements TEXT, work_hours TEXT, holidays TEXT, benefits TEXT,
  is_new BOOLEAN DEFAULT FALSE, posted_at TIMESTAMP DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS insurance_records (
  employee_id TEXT PRIMARY KEY, full_name TEXT, status TEXT,
  daily_benefit INT, remaining_days INT, next_review_date DATE
);

TRUNCATE jobs, companies, insurance_records;

INSERT INTO companies (id,name,address,employee_count) VALUES (1, '株式会社ミドリノ商事', '大阪府大阪市中央区', 120);
INSERT INTO companies (id,name,address,employee_count) VALUES (2, 'サクラテクノロジー株式会社', '東京都港区', 680);
INSERT INTO companies (id,name,address,employee_count) VALUES (3, '有限会社ハマノ製作所', '愛知県豊田市', 45);
INSERT INTO companies (id,name,address,employee_count) VALUES (4, '合同会社ノザワ物流', '神奈川県横浜市西区', 210);
INSERT INTO companies (id,name,address,employee_count) VALUES (5, '株式会社イチマルフーズ', '福岡県福岡市博多区', 350);
INSERT INTO companies (id,name,address,employee_count) VALUES (6, '青空ケアサービス合同会社', '北海道札幌市中央区', 85);
INSERT INTO companies (id,name,address,employee_count) VALUES (7, '富士川電機株式会社', '静岡県富士市', 1200);
INSERT INTO companies (id,name,address,employee_count) VALUES (8, 'みなと薬局チェーン', '広島県広島市中区', 160);
INSERT INTO companies (id,name,address,employee_count) VALUES (9, 'スズキメディカルクリニック', '東京都新宿区', 30);
INSERT INTO companies (id,name,address,employee_count) VALUES (10, 'あおぞら保育園運営機構', '宮城県仙台市青葉区', 95);
INSERT INTO companies (id,name,address,employee_count) VALUES (11, 'クローバーホテルズ', '沖縄県那覇市', 240);
INSERT INTO companies (id,name,address,employee_count) VALUES (12, '丸中建設株式会社', '新潟県新潟市中央区', 420);
INSERT INTO companies (id,name,address,employee_count) VALUES (13, 'やまびこ運輸', '長野県長野市', 180);
INSERT INTO companies (id,name,address,employee_count) VALUES (14, 'テラス食品工業', '群馬県高崎市', 320);
INSERT INTO companies (id,name,address,employee_count) VALUES (15, 'ネクストIT株式会社', '東京都渋谷区', 90);
INSERT INTO companies (id,name,address,employee_count) VALUES (16, 'みどり貿易商会', '神奈川県川崎市川崎区', 55);
INSERT INTO companies (id,name,address,employee_count) VALUES (17, 'みらい設計事務所', '京都府京都市下京区', 40);
INSERT INTO companies (id,name,address,employee_count) VALUES (18, 'カワセミ通信サービス', '大阪府大阪市北区', 110);
INSERT INTO companies (id,name,address,employee_count) VALUES (19, '高原リゾート株式会社', '長野県軽井沢町', 280);
INSERT INTO companies (id,name,address,employee_count) VALUES (20, '城南自動車整備工業', '東京都大田区', 65);
INSERT INTO companies (id,name,address,employee_count) VALUES (21, '浜辺水産加工', '三重県鳥羽市', 140);
INSERT INTO companies (id,name,address,employee_count) VALUES (22, 'ルミナス広告企画', '東京都千代田区', 75);
INSERT INTO companies (id,name,address,employee_count) VALUES (23, 'きずな介護センター', '兵庫県神戸市中央区', 200);
INSERT INTO companies (id,name,address,employee_count) VALUES (24, 'みなみ学習教室', '鹿児島県鹿児島市', 25);
INSERT INTO companies (id,name,address,employee_count) VALUES (25, 'ハーベスト農業法人', '北海道旭川市', 60);
INSERT INTO companies (id,name,address,employee_count) VALUES (26, 'クリスタルガラス工芸', '石川県金沢市', 35);
INSERT INTO companies (id,name,address,employee_count) VALUES (27, '森田警備保障', '埼玉県さいたま市大宮区', 190);
INSERT INTO companies (id,name,address,employee_count) VALUES (28, 'スカイロード物流センター', '千葉県市川市', 410);
INSERT INTO companies (id,name,address,employee_count) VALUES (29, 'マルハナ生活協同組合', '東京都世田谷区', 230);
INSERT INTO companies (id,name,address,employee_count) VALUES (30, 'ひまわり出版社', '東京都文京区', 50);

INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (1, 1, 'インフラエンジニア', '愛知県', '正社員', 3170000, 4080000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (2, 2, '保育士', '宮城県', '正社員', 3340000, 4360000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (3, 3, '品質管理', '静岡県', '契約社員', 3510000, 4640000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (4, 4, 'Webデザイナー', '新潟県', 'パート・アルバイト', 3680000, 4920000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (5, 5, '学習塾講師', '三重県', '正社員', 3850000, 5200000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (6, 6, 'システムエンジニア', '石川県', '正社員', 4020000, 5480000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (7, 7, '看護助手', '神奈川県', '正社員', 4190000, 5760000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (8, 8, '配送ドライバー', '福岡県', '契約社員', 4360000, 6040000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (9, 9, '営業職（個人）', '沖縄県', 'パート・アルバイト', 4530000, 6320000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', TRUE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (10, 10, '翻訳・通訳（英語）', '京都府', '正社員', 4700000, 6600000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (11, 11, '営業事務', '長野県', '正社員', 4870000, 6880000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (12, 12, 'データアナリスト', '埼玉県', '正社員', 5040000, 7160000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (13, 13, 'ホテルフロント', '鹿児島県', '契約社員', 5210000, 7440000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (14, 14, '設計エンジニア', '大阪府', 'パート・アルバイト', 5380000, 7720000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (15, 15, 'グラフィックデザイナー', '北海道', '正社員', 5550000, 6400000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (16, 16, '清掃スタッフ', '広島県', '正社員', 5720000, 6680000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (17, 17, 'フロントエンドエンジニア', '兵庫県', '正社員', 5890000, 6960000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (18, 18, '介護職員', '群馬県', '契約社員', 6060000, 7240000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', TRUE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (19, 19, '倉庫内作業', '千葉県', 'パート・アルバイト', 6230000, 7520000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (20, 20, 'カスタマーサポート', '東京都', '正社員', 6400000, 7800000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (21, 21, '翻訳・通訳（中国語）', '愛知県', '正社員', 3070000, 4580000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (22, 22, '経理事務', '宮城県', '正社員', 3240000, 4860000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (23, 23, 'プロジェクトマネージャー', '静岡県', '契約社員', 3410000, 5140000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (24, 24, '調理スタッフ', '新潟県', 'パート・アルバイト', 3580000, 5420000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (25, 25, '電気工事士', '三重県', '正社員', 3750000, 5700000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (26, 26, 'マーケティング企画', '石川県', '正社員', 3920000, 5980000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (27, 27, '警備員', '神奈川県', '正社員', 4090000, 6260000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', TRUE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (28, 28, 'バックエンドエンジニア', '福岡県', '契約社員', 4260000, 6540000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (29, 29, '薬剤師', '沖縄県', 'パート・アルバイト', 4430000, 6820000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (30, 30, '製造オペレーター', '京都府', '正社員', 4600000, 5500000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (31, 1, 'テレフォンオペレーター', '長野県', '正社員', 4770000, 5780000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (32, 2, '教育・講師', '埼玉県', '正社員', 4940000, 6060000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (33, 3, '総務人事', '鹿児島県', '契約社員', 5110000, 6340000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (34, 4, '医療事務', '大阪府', 'パート・アルバイト', 5280000, 6620000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (35, 5, '飲食店ホール', '北海道', '正社員', 5450000, 6900000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (36, 6, '営業職（法人）', '広島県', '正社員', 5620000, 7180000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', TRUE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (37, 7, '広報担当', '兵庫県', '正社員', 5790000, 7460000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (38, 8, '一般事務', '群馬県', '契約社員', 5960000, 7740000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (39, 9, 'インフラエンジニア', '千葉県', 'パート・アルバイト', 6130000, 8020000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (40, 10, '保育士', '東京都', '正社員', 6300000, 8300000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (41, 11, '品質管理', '愛知県', '正社員', 6470000, 8580000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (42, 12, 'Webデザイナー', '宮城県', '正社員', NULL, 5360000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (43, 13, '学習塾講師', '静岡県', '契約社員', 3310000, 5640000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (44, 14, 'システムエンジニア', '新潟県', 'パート・アルバイト', 3480000, 4320000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (45, 15, '看護助手', '三重県', '正社員', 3650000, 4600000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', TRUE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (46, 16, '配送ドライバー', '石川県', '正社員', 3820000, 4880000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (47, 17, '営業職（個人）', '神奈川県', '正社員', 3990000, 5160000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (48, 18, '翻訳・通訳（英語）', '福岡県', '契約社員', 4160000, 5440000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (49, 19, '営業事務', '沖縄県', 'パート・アルバイト', 4330000, 5720000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (50, 20, 'データアナリスト', '京都府', '正社員', 4500000, 6000000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (51, 21, 'ホテルフロント', '長野県', '正社員', 4670000, 6280000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (52, 22, '設計エンジニア', '埼玉県', '正社員', 4840000, 6560000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (53, 23, 'グラフィックデザイナー', '鹿児島県', '契約社員', 5010000, 6840000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (54, 24, '清掃スタッフ', '大阪府', 'パート・アルバイト', 5180000, 7120000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', TRUE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (55, 25, 'フロントエンドエンジニア', '北海道', '正社員', 5350000, 7400000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (56, 26, '介護職員', '広島県', '正社員', 5520000, 7680000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (57, 27, '倉庫内作業', '兵庫県', '正社員', 5690000, 7960000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (58, 28, 'カスタマーサポート', '群馬県', '契約社員', 5860000, 8240000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (59, 29, '翻訳・通訳（中国語）', '千葉県', 'パート・アルバイト', 6030000, 6920000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (60, 30, '経理事務', '東京都', '正社員', 6200000, 7200000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (61, 1, 'プロジェクトマネージャー', '愛知県', '正社員', 6370000, 7480000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (62, 2, '調理スタッフ', '宮城県', '正社員', 3040000, 4260000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (63, 3, '電気工事士', '静岡県', '契約社員', 3210000, 4540000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', TRUE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (64, 4, 'マーケティング企画', '新潟県', 'パート・アルバイト', 3380000, 4820000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (65, 5, '警備員', '三重県', '正社員', 3550000, 5100000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (66, 6, 'バックエンドエンジニア', '石川県', '正社員', 3720000, 5380000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (67, 7, '薬剤師', '神奈川県', '正社員', 3890000, 5660000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (68, 8, '製造オペレーター', '福岡県', '契約社員', 4060000, 5940000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (69, 9, 'テレフォンオペレーター', '沖縄県', 'パート・アルバイト', 4230000, 6220000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (70, 10, '教育・講師', '京都府', '正社員', 4400000, 6500000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (71, 11, '総務人事', '長野県', '正社員', 4570000, 6780000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (72, 12, '医療事務', '埼玉県', '正社員', 4740000, 7060000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', TRUE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (73, 13, '飲食店ホール', '鹿児島県', '契約社員', 4910000, 5740000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (74, 14, '営業職（法人）', '大阪府', 'パート・アルバイト', 5080000, 6020000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (75, 15, '広報担当', '北海道', '正社員', 5250000, 6300000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (76, 16, '一般事務', '広島県', '正社員', 5420000, 6580000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (77, 17, 'インフラエンジニア', '兵庫県', '正社員', 5590000, 6860000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (78, 18, '保育士', '群馬県', '契約社員', 5760000, 7140000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (79, 19, '品質管理', '千葉県', 'パート・アルバイト', 5930000, 7420000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (80, 20, 'Webデザイナー', '東京都', '正社員', 6100000, 7700000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (81, 21, '学習塾講師', '愛知県', '正社員', 6270000, 7980000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', TRUE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (82, 22, 'システムエンジニア', '宮城県', '正社員', 6440000, 8260000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (83, 23, '看護助手', '静岡県', '契約社員', 3110000, 5040000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (84, 24, '配送ドライバー', '新潟県', 'パート・アルバイト', 3280000, 5320000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (85, 25, '営業職（個人）', '三重県', '正社員', 3450000, 5600000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (86, 26, '翻訳・通訳（英語）', '石川県', '正社員', 3620000, 5880000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (87, 27, '営業事務', '神奈川県', '正社員', 3790000, 6160000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (88, 28, 'データアナリスト', '福岡県', '契約社員', 3960000, 4840000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (89, 29, 'ホテルフロント', '沖縄県', 'パート・アルバイト', 4130000, 5120000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (90, 30, '設計エンジニア', '京都府', '正社員', 4300000, 5400000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', TRUE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (91, 1, 'グラフィックデザイナー', '長野県', '正社員', 4470000, 5680000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (92, 2, '清掃スタッフ', '埼玉県', '正社員', 4640000, 5960000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (93, 3, 'フロントエンドエンジニア', '鹿児島県', '契約社員', 4810000, 6240000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (94, 4, '介護職員', '大阪府', 'パート・アルバイト', 4980000, 6520000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (95, 5, '倉庫内作業', '北海道', '正社員', 5150000, 6800000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (96, 6, 'カスタマーサポート', '広島県', '正社員', 5320000, 7080000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (97, 7, '翻訳・通訳（中国語）', '兵庫県', '正社員', 5490000, 7360000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (98, 8, '経理事務', '群馬県', '契約社員', 5660000, 7640000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (99, 9, 'プロジェクトマネージャー', '千葉県', 'パート・アルバイト', 5830000, 7920000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', TRUE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (100, 10, '調理スタッフ', '東京都', '正社員', 6000000, 8200000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (101, 11, '電気工事士', '愛知県', '正社員', 6170000, 8480000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (102, 12, 'マーケティング企画', '宮城県', '正社員', 6340000, 7160000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (103, 13, '警備員', '静岡県', '契約社員', 3010000, 3940000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (104, 14, 'バックエンドエンジニア', '新潟県', 'パート・アルバイト', 3180000, 4220000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (105, 15, '薬剤師', '三重県', '正社員', 3350000, 4500000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (106, 16, '製造オペレーター', '石川県', '正社員', 3520000, 4780000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (107, 17, 'テレフォンオペレーター', '神奈川県', '正社員', 3690000, 5060000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (108, 18, '教育・講師', '福岡県', '契約社員', 3860000, 5340000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', TRUE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (109, 19, '総務人事', '沖縄県', 'パート・アルバイト', 4030000, 5620000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (110, 20, '医療事務', '京都府', '正社員', 4200000, 5900000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (111, 21, '飲食店ホール', '長野県', '正社員', 4370000, 6180000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (112, 22, '営業職（法人）', '埼玉県', '正社員', 4540000, 6460000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (113, 23, '広報担当', '鹿児島県', '契約社員', 4710000, 6740000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (114, 24, '一般事務', '大阪府', 'パート・アルバイト', 4880000, 7020000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (115, 25, 'インフラエンジニア', '北海道', '正社員', 5050000, 7300000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (116, 26, '保育士', '広島県', '正社員', 5220000, 7580000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (117, 27, '品質管理', '兵庫県', '正社員', 5390000, 6260000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', TRUE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (118, 28, 'Webデザイナー', '群馬県', '契約社員', 5560000, 6540000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (119, 29, '学習塾講師', '千葉県', 'パート・アルバイト', 5730000, 6820000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);
INSERT INTO jobs (id,company_id,title,location,employment_type,salary_min,salary_max,description,requirements,work_hours,holidays,benefits,is_new) VALUES (120, 30, 'システムエンジニア', '東京都', '正社員', 5900000, 7100000, '業務の概要・詳細については、求人票および面接時にご説明いたします。経験者・未経験者ともに歓迎しています。社内研修制度も充実しておりますので、安心してご応募ください。', '・高卒以上
・普通自動車免許（AT限定可）
・基本的なPC操作（Word, Excel）
・コミュニケーションに前向きな方', '09:00〜18:00（休憩60分）', '土日祝、年末年始、夏季休暇', '雇用保険・労災保険・健康保険・厚生年金', FALSE);

INSERT INTO insurance_records VALUES ('EI-0001', '田中 太郎', '受給中', 5637, 85, TO_DATE('2026-12-' || LPAD((((1*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0002', '山本 花子', '受給中', 5774, 80, TO_DATE('2026-12-' || LPAD((((2*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0003', '佐藤 健一', '受給完了', 5911, 75, TO_DATE('2026-12-' || LPAD((((3*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0004', '鈴木 みどり', '初回認定前', 6048, 70, TO_DATE('2026-12-' || LPAD((((4*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0005', '高橋 大輔', '受給中', 6185, 65, TO_DATE('2026-12-' || LPAD((((5*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0006', '渡辺 さくら', '受給中', 6322, 60, TO_DATE('2026-12-' || LPAD((((6*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0007', '伊藤 直樹', '受給中', 6459, 55, TO_DATE('2026-12-' || LPAD((((7*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0008', '中村 恵美', '受給完了', 6596, 50, TO_DATE('2026-12-' || LPAD((((8*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0009', '小林 勇', '初回認定前', 6733, 45, TO_DATE('2026-12-' || LPAD((((9*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0010', '加藤 美和', '受給中', 6870, 40, TO_DATE('2026-12-' || LPAD((((10*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0011', '吉田 修', '受給中', 7007, 35, TO_DATE('2026-12-' || LPAD((((11*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0012', '山田 ゆり', '受給中', 7144, 30, TO_DATE('2026-12-' || LPAD((((12*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0013', '森 翔太', '受給完了', 7281, 25, TO_DATE('2026-12-' || LPAD((((13*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0014', '池田 杏', '初回認定前', 7418, 20, TO_DATE('2026-12-' || LPAD((((14*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0015', '松本 和也', '受給中', 7555, 15, TO_DATE('2026-12-' || LPAD((((15*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0016', '井上 真理', '受給中', 7692, 10, TO_DATE('2026-12-' || LPAD((((16*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0017', '清水 翔', '受給中', 7829, 5, TO_DATE('2026-12-' || LPAD((((17*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0018', '橋本 奈々', '受給完了', 7966, 90, TO_DATE('2026-12-' || LPAD((((18*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0019', '斎藤 浩二', '初回認定前', 8103, 85, TO_DATE('2026-12-' || LPAD((((19*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));
INSERT INTO insurance_records VALUES ('EI-0020', '岡田 千尋', '受給中', 8240, 80, TO_DATE('2026-12-' || LPAD((((20*3)%28)+1)::text, 2, '0'), 'YYYY-MM-DD'));

-- ===========================================================
-- Datadog DBM — user + pg_stat_statements + explain function
-- ===========================================================
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;

-- Dedicated low-privilege user for the Datadog Agent's postgres check.
CREATE USER datadog WITH PASSWORD 'datadog';
GRANT pg_monitor TO datadog;
GRANT SELECT ON pg_stat_database TO datadog;

CREATE SCHEMA IF NOT EXISTS datadog;
GRANT USAGE ON SCHEMA datadog TO datadog;
GRANT USAGE ON SCHEMA public  TO datadog;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO datadog;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO datadog;

CREATE OR REPLACE FUNCTION datadog.explain_statement(
    l_query     TEXT,
    OUT explain JSON
) RETURNS SETOF JSON AS
$$
DECLARE
    curs REFCURSOR;
    plan JSON;
BEGIN
    OPEN curs FOR EXECUTE pg_catalog.concat('EXPLAIN (FORMAT JSON) ', l_query);
    FETCH curs INTO plan;
    CLOSE curs;
    RETURN QUERY SELECT plan;
END;
$$
LANGUAGE 'plpgsql'
RETURNS NULL ON NULL INPUT
SECURITY DEFINER;

GRANT EXECUTE ON FUNCTION datadog.explain_statement(TEXT) TO datadog;

-- ===========================================================
-- Users (会員管理) — populated by user-service /register
-- ===========================================================
CREATE TABLE IF NOT EXISTS users (
    id            SERIAL PRIMARY KEY,
    username      TEXT NOT NULL UNIQUE,
    email         TEXT,
    password_hash TEXT NOT NULL,
    full_name     TEXT,
    created_at    TIMESTAMP DEFAULT NOW()
);
GRANT SELECT ON users TO datadog;

-- ===========================================================
-- Applications (応募履歴) & employer-posted jobs
-- ===========================================================
ALTER TABLE jobs ADD COLUMN IF NOT EXISTS posted_by_user_id INT REFERENCES users(id);

CREATE TABLE IF NOT EXISTS applications (
    id          SERIAL PRIMARY KEY,
    user_id     INT NOT NULL REFERENCES users(id),
    job_id      INT NOT NULL REFERENCES jobs(id),
    applied_at  TIMESTAMP DEFAULT NOW(),
    UNIQUE (user_id, job_id)
);
GRANT SELECT ON applications TO datadog;

-- ===========================================================
-- Demo: boost job 42 (the NULL-bomb) so it shows at the TOP of
-- the homepage's 新着求人 feed, making the error scenario reachable
-- through natural UI clicks (not URL editing).
-- ===========================================================
UPDATE jobs
   SET is_new    = TRUE,
       posted_at = NOW() + INTERVAL '1 day'
 WHERE id = 42;
