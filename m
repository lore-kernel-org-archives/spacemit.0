Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205612;
	b=G6zUEqKjJ0q9BAp52PkkIjsveTzHF22BGmkSKLAX3PcKz2gcfDOy5ng7QHlVxOu2n7FR
	 FHTLf/xXq8MZvcR3/inMnpy6jHfWLbVJkg4sYxQCQ9cK0g0mXUGa7BKo5tHzCHVoEQXsC
	 pEWEmnrOdffEIxtzwNqhspDHXa5S4s95nMPFICy34wDy0OCS4slYC1mSHyL1CyslpamjK
	 Ig2Uor+KbNfU8OVKT1isIRicN67FAfvy0Rfu3/sGtIfBeakSNfIhfp2/expi9OAf5ndrc
	 F5yI4Kq9leYpTZXTexc8pT5VXaJiIb5nxuxdYF5m1qp4HW84Q2LKLazfXDYonSbSoGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205612;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status;
	bh=cK1ak4xJ20CyQ0X/rgWdI6I55FqiSUbIOUfHh9ZfUtc=;
	b=SgX9nbs7OB8B2j/zAZcORb83vCuTSWaf9Fq6RxIoQrSjl9ugLR3k2fuBN70z9euy+/XP
	 nshw4iKAGDZHrR2Vqo0z4JDaNQKU9AWbXriR3sjnCJ1oWukC/7LhfIba2RfPJO5Bl7ztj
	 392t1Yo3PuLT9CeQIme7o1GjlM7ZS0KUBTLi4i+DDQ7VTSaQVlJjlLNxK2XJW+bx/3K3M
	 sCk85hH8l6Ijgv/nvNr8zGS4fVZFSkhl1yfB/Dhp8O2ZBLtjiKrVv8XNuPwUSrM/BnoFC
	 W0GzLUMV2x4YgtdbDsYU49sgd+cJCKQrUeoKc4Teh3pzQGY+w/fmpD+cmmwgIiRVgLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jmu.edu.cn;
	spf=pass smtp.mailfrom=jmu.edu.cn;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771F5606A322
	for <spacemit@lists.linux.dev>; Wed,  2 Dec 2026 10:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 771F5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jmu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jmu.edu.cn
Received: from Vostro-3710.. (unknown [14.220.232.40])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d1ff3fc;
	Wed, 2 Dec 2026 18:00:08 +0800 (GMT+08:00)
From: Chukun Pan <amadeus@jmu.edu.cn>
To: Yixun Lan <dlan@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Conor Dooley <conor+dt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	devicetree@vger.kernel.org,
	Chukun Pan <amadeus@jmu.edu.cn>
Subject: [PATCH 2/2] riscv: dts: spacemit: sort nodes on BPI-F3
Date: Wed,  2 Dec 2026 18:00:01 +0800
Message-Id: <20261202100001.1278152-2-amadeus@jmu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202100001.1278152-1-amadeus@jmu.edu.cn>
References: <20261202100001.1278152-1-amadeus@jmu.edu.cn>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa236327d8803a2kunm76ffe0d24bf184
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGhpPVk1LGB5KSUNCGE5PQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKT1VJSUtVSUhJVU9LWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++

Sort the nodes for DT. Also reorder the properties of the sdhci0 node.

Signed-off-by: Chukun Pan <amadeus@jmu.edu.cn>
---
 .../boot/dts/spacemit/k1-bananapi-f3.dts      | 56 +++++++++----------
 1 file changed, 28 insertions(+), 28 deletions(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
index 32b62f9522e9..4a9f8b0aa326 100644
--- a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
+++ b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
@@ -166,16 +166,6 @@ rgmii1: phy@1 {
 	};
 };
 
-&pdma {
-	status = "okay";
-};
-
-&qspi {
-	pinctrl-names = "default";
-	pinctrl-0 = <&qspi_cfg>;
-	status = "okay";
-};
-
 &i2c2 {
 	pinctrl-0 = <&i2c2_0_cfg>;
 	pinctrl-names = "default";
@@ -366,6 +356,34 @@ &pcie2 {
 	status = "okay";
 };
 
+&pdma {
+	status = "okay";
+};
+
+&qspi {
+	pinctrl-names = "default";
+	pinctrl-0 = <&qspi_cfg>;
+	status = "okay";
+};
+
+&sdhci0 {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	cd-gpios = <&gpio K1_GPIO(80) (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>;
+	disable-wp;
+	no-mmc;
+	no-sdio;
+	pinctrl-names = "default", "uhs";
+	pinctrl-0 = <&mmc1_cfg>;
+	pinctrl-1 = <&mmc1_uhs_cfg>;
+	sd-uhs-sdr25;
+	sd-uhs-sdr50;
+	sd-uhs-sdr104;
+	vmmc-supply = <&buck4>;
+	vqmmc-supply = <&aldo1>;
+	status = "okay";
+};
+
 &spi3 {
 	pinctrl-0 = <&ssp3_0_cfg>;
 	pinctrl-names = "default";
@@ -421,21 +439,3 @@ hub_3_0: hub@2 {
 		reset-gpios = <&gpio K1_GPIO(124) GPIO_ACTIVE_LOW>;
 	};
 };
-
-&sdhci0 {
-	pinctrl-names = "default", "uhs";
-	pinctrl-0 = <&mmc1_cfg>;
-	pinctrl-1 = <&mmc1_uhs_cfg>;
-	bus-width = <4>;
-	cd-gpios = <&gpio K1_GPIO(80) (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>;
-	no-mmc;
-	no-sdio;
-	disable-wp;
-	cap-sd-highspeed;
-	vmmc-supply = <&buck4>;
-	vqmmc-supply = <&aldo1>;
-	sd-uhs-sdr25;
-	sd-uhs-sdr50;
-	sd-uhs-sdr104;
-	status = "okay";
-};
-- 
2.34.1

