Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205611;
	b=t2tCIhpbQAJadqeSKKftLHjy7jd9lKw5tsdrKbrY1Yd9JzNsmEKK+uiESzgB1fOFTks2
	 u6/J1KEo0qXG1mpnvuZ+3ofCmdkBJIYxAX6z4lcWMFFLofGC27vK8h4qz7Q2aHDIX79MW
	 3XxcbPWTr5wQM3QgwmcY7bY6VPxCqk6lP++WMwcUx4S/sKAaSDhzoChu+jzOZXu+/0fuc
	 aVeMTzgXeSLNCw2CAKRt7YdBsZ7PZFepsvniSHRaWjGIJP1FPdkB+SdNo1f3ozFxkoqV1
	 HQIkvDcGHT/jxEoEJUjQdxEmrUmqTg4em7Oo12wAdFytBQxfDztyBB159GGEcLco9Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205611;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status;
	bh=I6pgGp7oo4upsUt7NSXqHutEFqJAMwrcSAUFSKkIyHQ=;
	b=tC85hAIDSaWCbjnuSIlptuiNRcT+HKuCElXsREKCHmDK+U0qAUFeJYQlULKwAkAFMECH
	 pZeqoOpjcVmDP/FZsLMpFJILZZY6xIrZWtIJ3n8aKT9GJMJZlgoLcfjLKAsxyCcVvpekT
	 6vFRncypej21lCU2pU+vB+VXdHd189qXuJJTpP6OBav82XeD7h6cJbeiQXkNvjn9QnTIQ
	 LKlVDMZDcjjXq+R/97gt1xmA019qFcQ/4irHaQ7GAlYgSXorL/rJWZPypFtZjs44dJxQ9
	 Hyvh/+Tk1XjOiZT6SGDIH2Y0eWhS66EDeXL17R7LccjtuA1AyufE9lUoXU4T9psJzDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jmu.edu.cn;
	spf=pass smtp.mailfrom=jmu.edu.cn;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B74606A329
	for <spacemit@lists.linux.dev>; Wed,  2 Dec 2026 10:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B74606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jmu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jmu.edu.cn
Received: from Vostro-3710.. (unknown [14.220.232.40])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d1ff3f6;
	Wed, 2 Dec 2026 18:00:05 +0800 (GMT+08:00)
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
Subject: [PATCH 1/2] riscv: dts: spacemit: correct regulator for BPI-F3
Date: Wed,  2 Dec 2026 18:00:00 +0800
Message-Id: <20261202100001.1278152-1-amadeus@jmu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa23632723d03a2kunm76ffe0d24bf171
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGE0aVktOGktITxhKHU9PS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKT1VJSUtVSUhJVU9LWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++

Correct the regulators name based on the schematic. Remove
regulators that do not have driver/device dependencies.

Signed-off-by: Chukun Pan <amadeus@jmu.edu.cn>
---
As per previous discussions[1], remove regulators that do not
have driver/device dependencies.
[1] https://lore.kernel.org/lkml/20260516134602-GKA3679294@kernel.org/
---
 .../boot/dts/spacemit/k1-bananapi-f3.dts      | 60 ++++++++-----------
 1 file changed, 25 insertions(+), 35 deletions(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
index 7994d8eaf337..32b62f9522e9 100644
--- a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
+++ b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
@@ -37,50 +37,40 @@ led1 {
 		};
 	};
 
-	pcie_vcc_3v3: regulator-pcie-vcc3v3 {
+	pcie_vcc3v3: regulator-pcie-vcc3v3 {
 		compatible = "regulator-fixed";
-		regulator-name = "PCIE_VCC3V3";
+		regulator-name = "pcie_vcc3v3";
 		regulator-min-microvolt = <3300000>;
 		regulator-max-microvolt = <3300000>;
 		regulator-always-on;
 	};
 
-	reg_dc_in: regulator-dc-in-12v {
+	vcc4v0_sys: regulator-vcc4v0-sys {
 		compatible = "regulator-fixed";
-		regulator-name = "dc_in_12v";
-		regulator-min-microvolt = <12000000>;
-		regulator-max-microvolt = <12000000>;
-		regulator-boot-on;
-		regulator-always-on;
-	};
-
-	reg_vcc_4v: regulator-vcc-4v {
-		compatible = "regulator-fixed";
-		regulator-name = "vcc_4v";
+		regulator-name = "vcc4v0_sys";
 		regulator-min-microvolt = <4000000>;
 		regulator-max-microvolt = <4000000>;
 		regulator-boot-on;
 		regulator-always-on;
-		vin-supply = <&reg_dc_in>;
 	};
 
-	regulator-usb3-vbus-5v {
+	vcc5v_vbus: regulator-vcc5v-vbus {
 		compatible = "regulator-fixed";
-		regulator-name = "USB30_VBUS";
+		enable-active-high;
+		gpio = <&gpio K1_GPIO(97) GPIO_ACTIVE_HIGH>;
+		regulator-name = "5v_vbus";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
 		regulator-always-on;
-		gpio = <&gpio K1_GPIO(97) GPIO_ACTIVE_HIGH>;
-		enable-active-high;
 	};
 
-	usb3_hub_5v: regulator-usb3-hub-5v {
+	vcc5v0_hub: regulator-vcc5v0-hub {
 		compatible = "regulator-fixed";
-		regulator-name = "USB30_HUB";
+		enable-active-high;
+		gpio = <&gpio K1_GPIO(123) GPIO_ACTIVE_HIGH>;
+		regulator-name = "vcc5v0_hub";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
-		gpio = <&gpio K1_GPIO(123) GPIO_ACTIVE_HIGH>;
-		enable-active-high;
 	};
 };
 
@@ -226,13 +216,13 @@ pmic@41 {
 		reg = <0x41>;
 		bootph-pre-ram;
 		interrupts = <64>;
-		vin1-supply = <&reg_vcc_4v>;
-		vin2-supply = <&reg_vcc_4v>;
-		vin3-supply = <&reg_vcc_4v>;
-		vin4-supply = <&reg_vcc_4v>;
-		vin5-supply = <&reg_vcc_4v>;
-		vin6-supply = <&reg_vcc_4v>;
-		aldoin-supply = <&reg_vcc_4v>;
+		vin1-supply = <&vcc4v0_sys>;
+		vin2-supply = <&vcc4v0_sys>;
+		vin3-supply = <&vcc4v0_sys>;
+		vin4-supply = <&vcc4v0_sys>;
+		vin5-supply = <&vcc4v0_sys>;
+		vin6-supply = <&vcc4v0_sys>;
+		aldoin-supply = <&vcc4v0_sys>;
 		dldoin1-supply = <&buck5>;
 		dldoin2-supply = <&buck5>;
 
@@ -352,11 +342,11 @@ &pcie1_phy {
 
 &pcie1_port {
 	phys = <&pcie1_phy>;
-	vpcie3v3-supply = <&pcie_vcc_3v3>;
+	vpcie3v3-supply = <&pcie_vcc3v3>;
 };
 
 &pcie1 {
-	vpcie3v3-supply = <&pcie_vcc_3v3>;
+	vpcie3v3-supply = <&pcie_vcc3v3>;
 	status = "okay";
 };
 
@@ -368,11 +358,11 @@ &pcie2_phy {
 
 &pcie2_port {
 	phys = <&pcie2_phy>;
-	vpcie3v3-supply = <&pcie_vcc_3v3>;
+	vpcie3v3-supply = <&pcie_vcc3v3>;
 };
 
 &pcie2 {
-	vpcie3v3-supply = <&pcie_vcc_3v3>;
+	vpcie3v3-supply = <&pcie_vcc3v3>;
 	status = "okay";
 };
 
@@ -418,7 +408,7 @@ &usb_dwc3 {
 	hub_2_0: hub@1 {
 		compatible = "usb2109,2817";
 		reg = <0x1>;
-		vdd-supply = <&usb3_hub_5v>;
+		vdd-supply = <&vcc5v0_hub>;
 		peer-hub = <&hub_3_0>;
 		reset-gpios = <&gpio K1_GPIO(124) GPIO_ACTIVE_LOW>;
 	};
@@ -426,7 +416,7 @@ hub_2_0: hub@1 {
 	hub_3_0: hub@2 {
 		compatible = "usb2109,817";
 		reg = <0x2>;
-		vdd-supply = <&usb3_hub_5v>;
+		vdd-supply = <&vcc5v0_hub>;
 		peer-hub = <&hub_2_0>;
 		reset-gpios = <&gpio K1_GPIO(124) GPIO_ACTIVE_LOW>;
 	};
-- 
2.34.1

