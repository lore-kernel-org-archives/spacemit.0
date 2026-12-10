Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868649;
	b=PMJQDxiSO/TJl0IWX63uWMpI1oYLLTFAn3sfTpAbmiIl6hjZcxFuRqCvhEs2p50rvASp
	 wUqmqD4AP0fUB2/N/9w1AaCWzZza2dNmisIl/I1pmnrvNHXJuNdL+S4xWeoRvMMogU90s
	 txAiufb+jMO5BO59Z0Ljf2wPAfZPx/xAmZMzrS0hO6Rw9cW1WKHeOzz04h8lqP/SXqGCd
	 iouwErXbsFHrQdGtbtInrSGWRK+JmI0kjyvh251tM4KpYi26+EAgc77SqYddTwe8eJkbx
	 47F8jYeQp7rU6WJlLRKgGdsZ0Nc9ZjH6wBIYTBAGT2THeBTJYmi9Ch5PnFLZg2CdoVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868649;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=ogIAv3npJlNJSClcCWJzXGtU1DPUulmrm18v/P5W0VA=;
	b=m3YsdJuD+D3xAuEyS1+dIkHw+3whVvzFIdhK3RogybbLbCreJQGUlZpwFEz5qHVDsBiB
	 oossRfJ8uPrH5BQ+o3ucerBEZlIagxr+z145hZq/0e6JOMgVt1tMjmNvLdOINGb+wnG16
	 CaiWWJCnNu2xGkjPTG4+DkPCB9wOXkXBnHwHSp1yiLV9jfUjpzW4yHwjcAtahjnqmzU0O
	 k2ilZ5OJjhcaGnxBvKH4j3EgkfIzEcbBvQCbxrzowf4aKymn9mUZ4v7YGLQ4sHRTU92k0
	 KjvrqApEcyAkqbTW1MqHsI0u9uUqeKWGCgD1DL7hZ50Ko2EqfaeuwgX1V6+A2/F1Dyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=xFTX75LN;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364E9606A31A
	for <spacemit@lists.linux.dev>; Thu, 10 Dec 2026 02:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 364E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=xFTX75LN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796868626;
	bh=ogIAv3npJlNJSClcCWJzXGtU1DPUulmrm18v/P5W0VA=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=xFTX75LN5cpxeyFFkxAZJxcoRKO+LV4qEEXhndsDwP55j93kYzj3hrpsJ0bewAfvD
	 jMDEyUWk3EdCJBaD3osDy4GMLchODGrzRF2PCuhfTSaPo0w10Oat9IPohvnRF99UXH
	 DCArwEuIM9M749zhu9xe1wYZaueWoi7IdOpqoLP8=
X-QQ-mid: esmtpsz11t1796868621t62ccbd5b
X-QQ-Originating-IP: 5B+ikuOxeM6rnlf48xDFWI2i7QXxfef3ZuzRnUKjJWc=
Received: from snode5.dc.com ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 10 Dec 2026 10:10:18 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8328810487399920174
EX-QQ-RecipientCnt: 14
From: Chunyan Zhang <chunyan.zhang@linux.spacemit.com>
To: Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: spacemit@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH V2] riscv: dts: spacemit: sort K1/K3 pinctrl configs alphabetically
Date: Thu, 10 Dec 2026 10:10:11 +0800
Message-Id: <20261210021011.4136442-1-chunyan.zhang@linux.spacemit.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Ns4SmXjqbGH3vZNHVWj7JlXANVPxudcWVXFaQFFqzGOL0AyoXIPM4zBz
	axLHKdwgNZxIGEdBiRR5NVn6+ggavHs4NAzBtG3fhqGNmCKwBMqN6w2lQQ/CqJo10u83c9W
	Tlc6ManPrLv+HAuKu8gk38MdBW98YtdOxwqRiQvUHp3OIFjCYUCtdCBT0LKvI1YOOhMR+6+
	RJjAwbUs4IIMzMjKSZOHDSKhc21Uo1E6Q3cltXA7U7pDlPfc7aCCwRb7kbSnjP0//uSiyGy
	q6koTm1gO5wttdzX/3fqok/f6tiGwqFo3aveaBt+SUdxEMzswEQKH9ZWhlJABp3aDwW4yBs
	GDd2nLNZwG5P4PcWtoA6fVHR/UYuEbUTwBopWWiXpuqj6jDLxtu7JY/ny4p77Pw2+5Z7gXz
	r/yTg12YAASBA1cei/F7MCxovvbBdtPSyoNrew3Tzg2i0wrMacHk2yBe6HZ+wwdB9SQ2FWW
	lkDImrM7kUwy9JMXq9ig1Za0YKNYYaNPqapIQoyvpfCLrRPjB4W1YYlvRvUqxrK25GqQR+Y
	nmfl1NuqdR2+wdpnE2yORf4hk4dvXcdNj0SGyvwL6cEb1P6aMRgWr+2U9AZ5ebQvTMJ9hv3
	RHBe4gwSmy7TXWtt5LjQE9IcTp0B2S+sFDTJFSgxoEO0V+za3oMzhdgVsRLAr5DvFvqdQGQ
	uYn9x5DElcoHxQVlc/7GC3sQZOs2kG4nQ7bTSpoyPdXanMbPJumVHqm6KK/MZihcoRlptih
	GAnZohz26ndlCCZ+tvrFnkio+Po5KQtzeqJPJaQA0ZaGiXk9+6guQH+42YIcNc9wif7PPat
	wqdH33AIVW1O6So8VCONy3uUxgFnIS1x9ZtX/9kRSYcY5SXlMu+aNZHNFOCsz8fQRg7RW/S
	+tuTbn88BMbuVA+P21f5rGtCspLDTPMdq3WyS1TzDlaY7GXQq7ImOvsitkOtp3L0VT7gobg
	Sp0m/RfcuydhmwdQwQjzNV1aq6PiHrPkr1uqSUrORyYC4ss085EHMUONrOWuDTMYDWf1TT9
	LJTOHwh+bqb99SyRgYr1LtK+4NRiG+TK1o+A3CsazSCebh/CWBRYcScwt9znxUPk8YtxacA
	ERBlQkiAaguQbtjgndl1aLbiwVfJZMkGA==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

Sort the pin configuration nodes alphabetically in the K1 and K3
pinctrl files.

No functional change.

Signed-off-by: Chunyan Zhang <chunyan.zhang@linux.spacemit.com>
---
V2:
- Place gmac0/1 phy nodes before rgmii in k3-pinctrl.dtsi.

V1: https://lore.kernel.org/all/20261209113116.1460442-1-chunyan.zhang@linux.spacemit.com/
---
 arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi | 202 +++++++++----------
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 114 +++++------
 2 files changed, 158 insertions(+), 158 deletions(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi
index 8c57ca05dabd..5cf245703bdf 100644
--- a/arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi
@@ -89,6 +89,87 @@ i2c8-0-pins {
 		};
 	};
 
+	mmc1_cfg: mmc1-cfg {
+		mmc1-data-cmd-pins {
+			pinmux = <K1_PADCONF(104, 0)>,   /* mmc1_d3 */
+				 <K1_PADCONF(105, 0)>,   /* mmc1_d2 */
+				 <K1_PADCONF(106, 0)>,   /* mmc1_d1 */
+				 <K1_PADCONF(107, 0)>,   /* mmc1_d0 */
+				 <K1_PADCONF(108, 0)>;   /* mmc1_cmd */
+			bias-pull-up = <1>;
+			drive-strength = <19>;
+			power-source = <3300>;
+		};
+
+		mmc1-clk-pins {
+			pinmux = <K1_PADCONF(109, 0)>;   /* mmc1_clk */
+			bias-pull-down = <1>;
+			drive-strength = <19>;
+			power-source = <3300>;
+		};
+	};
+
+	mmc1_uhs_cfg: mmc1-uhs-cfg {
+		mmc1-data-cmd-pins {
+			pinmux = <K1_PADCONF(104, 0)>,   /* mmc1_d3 */
+				 <K1_PADCONF(105, 0)>,   /* mmc1_d2 */
+				 <K1_PADCONF(106, 0)>,   /* mmc1_d1 */
+				 <K1_PADCONF(107, 0)>,   /* mmc1_d0 */
+				 <K1_PADCONF(108, 0)>;   /* mmc1_cmd */
+			bias-pull-up = <1>;
+			drive-strength = <42>;
+			power-source = <1800>;
+		};
+
+		mmc1-clk-pins {
+			pinmux = <K1_PADCONF(109, 0)>;   /* mmc1_clk */
+			bias-pull-down = <1>;
+			drive-strength = <42>;
+			power-source = <1800>;
+		};
+	};
+
+	pcie0_3_cfg: pcie0-3-cfg {
+		pcie0-3-pins {
+			pinmux = <K1_PADCONF(54, 3)>,	/* PERST# */
+				 <K1_PADCONF(55, 3)>,	/* WAKE# */
+				 <K1_PADCONF(53, 3)>;	/* CLKREQ# */
+
+			bias-pull-up = <0>;
+			drive-strength = <21>;
+		};
+	};
+
+	pcie1_3_cfg: pcie1-3-cfg {
+		pcie1-3-pins {
+			pinmux = <K1_PADCONF(59, 4)>,	/* PERST# */
+				 <K1_PADCONF(60, 4)>,	/* WAKE# */
+				 <K1_PADCONF(61, 4)>;	/* CLKREQ# */
+
+			bias-pull-up = <0>;
+			drive-strength = <21>;
+		};
+	};
+
+	pcie2_4_cfg: pcie2-4-cfg {
+		pcie2-4-pins {
+			pinmux = <K1_PADCONF(62, 4)>,	/* PERST# */
+				 <K1_PADCONF(112, 3)>,	/* WAKE# */
+				 <K1_PADCONF(117, 4)>;	/* CLKREQ# */
+
+			bias-pull-up = <0>;
+			drive-strength = <21>;
+		};
+	};
+
+	pwm14_1_cfg: pwm14-1-cfg {
+		pwm14-1-pins {
+			pinmux = <K1_PADCONF(44, 4)>;
+			bias-pull-up = <0>;
+			drive-strength = <32>;
+		};
+	};
+
 	qspi_cfg: qspi-cfg {
 		qspi-pins {
 			pinmux = <K1_PADCONF(98, 0)>,    /* QSPI_DATA3 */
@@ -110,6 +191,26 @@ qspi-cs1-pins {
 		};
 	};
 
+	ssp3_0_cfg: ssp3-0-cfg {
+		ssp3-0-pins {
+			pinmux = <K1_PADCONF(75, 2)>,	/* SCLK */
+				 <K1_PADCONF(77, 2)>,	/* MOSI  */
+				 <K1_PADCONF(78, 2)>;	/* MISO */
+
+			bias-disable;
+			drive-strength = <19>;
+			power-source = <3300>;
+		};
+
+		ssp3-0-frm-pins {
+			pinmux = <K1_PADCONF(76, 2)>;	/* FRM (frame) */
+
+			bias-pull-up = <0>;
+			drive-strength = <19>;
+			power-source = <3300>;
+		};
+	};
+
 	/omit-if-no-ref/
 	uart0_0_cfg: uart0-0-cfg {
 		uart0-0-pins {
@@ -545,105 +646,4 @@ uart9-2-pins {
 			drive-strength = <32>;
 		};
 	};
-
-	pcie0_3_cfg: pcie0-3-cfg {
-		pcie0-3-pins {
-			pinmux = <K1_PADCONF(54, 3)>,	/* PERST# */
-				 <K1_PADCONF(55, 3)>,	/* WAKE# */
-				 <K1_PADCONF(53, 3)>;	/* CLKREQ# */
-
-			bias-pull-up = <0>;
-			drive-strength = <21>;
-		};
-	};
-
-	pcie1_3_cfg: pcie1-3-cfg {
-		pcie1-3-pins {
-			pinmux = <K1_PADCONF(59, 4)>,	/* PERST# */
-				 <K1_PADCONF(60, 4)>,	/* WAKE# */
-				 <K1_PADCONF(61, 4)>;	/* CLKREQ# */
-
-			bias-pull-up = <0>;
-			drive-strength = <21>;
-		};
-	};
-
-	pcie2_4_cfg: pcie2-4-cfg {
-		pcie2-4-pins {
-			pinmux = <K1_PADCONF(62, 4)>,	/* PERST# */
-				 <K1_PADCONF(112, 3)>,	/* WAKE# */
-				 <K1_PADCONF(117, 4)>;	/* CLKREQ# */
-
-			bias-pull-up = <0>;
-			drive-strength = <21>;
-		};
-	};
-
-	pwm14_1_cfg: pwm14-1-cfg {
-		pwm14-1-pins {
-			pinmux = <K1_PADCONF(44, 4)>;
-			bias-pull-up = <0>;
-			drive-strength = <32>;
-		};
-	};
-
-	ssp3_0_cfg: ssp3-0-cfg {
-		ssp3-0-pins {
-			pinmux = <K1_PADCONF(75, 2)>,	/* SCLK */
-				 <K1_PADCONF(77, 2)>,	/* MOSI  */
-				 <K1_PADCONF(78, 2)>;	/* MISO */
-
-			bias-disable;
-			drive-strength = <19>;
-			power-source = <3300>;
-		};
-
-		ssp3-0-frm-pins {
-			pinmux = <K1_PADCONF(76, 2)>;	/* FRM (frame) */
-
-			bias-pull-up = <0>;
-			drive-strength = <19>;
-			power-source = <3300>;
-		};
-	};
-
-	mmc1_cfg: mmc1-cfg {
-		mmc1-data-cmd-pins {
-			pinmux = <K1_PADCONF(104, 0)>,   /* mmc1_d3 */
-				 <K1_PADCONF(105, 0)>,   /* mmc1_d2 */
-				 <K1_PADCONF(106, 0)>,   /* mmc1_d1 */
-				 <K1_PADCONF(107, 0)>,   /* mmc1_d0 */
-				 <K1_PADCONF(108, 0)>;   /* mmc1_cmd */
-			bias-pull-up = <1>;
-			drive-strength = <19>;
-			power-source = <3300>;
-		};
-
-		mmc1-clk-pins {
-			pinmux = <K1_PADCONF(109, 0)>;   /* mmc1_clk */
-			bias-pull-down = <1>;
-			drive-strength = <19>;
-			power-source = <3300>;
-		};
-	};
-
-	mmc1_uhs_cfg: mmc1-uhs-cfg {
-		mmc1-data-cmd-pins {
-			pinmux = <K1_PADCONF(104, 0)>,   /* mmc1_d3 */
-				 <K1_PADCONF(105, 0)>,   /* mmc1_d2 */
-				 <K1_PADCONF(106, 0)>,   /* mmc1_d1 */
-				 <K1_PADCONF(107, 0)>,   /* mmc1_d0 */
-				 <K1_PADCONF(108, 0)>;   /* mmc1_cmd */
-			bias-pull-up = <1>;
-			drive-strength = <42>;
-			power-source = <1800>;
-		};
-
-		mmc1-clk-pins {
-			pinmux = <K1_PADCONF(109, 0)>;   /* mmc1_clk */
-			bias-pull-down = <1>;
-			drive-strength = <42>;
-			power-source = <1800>;
-		};
-	};
 };
diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
index cb4f4f4e33af..5a8ae84da34d 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
@@ -11,6 +11,16 @@
 #define K3_GPIO(x)	(x / 32) (x % 32)
 
 &pinctrl {
+	gmac0_phy_0_cfg: gmac0-phy-0-cfg {
+		gmac0-phy-0-pins {
+			pinmux = <K3_PADCONF(14, 1)>;   /* gmac0_int */
+
+			bias-disable;
+			drive-strength = <25>;
+			power-source = <1800>;
+		};
+	};
+
 	gmac0_rgmii_0_cfg: gmac0-rgmii-0-cfg {
 		gmac0-rgmii-0-pins {
 			pinmux = <K3_PADCONF(0, 1)>,	/* gmac0_rxdv */
@@ -35,9 +45,9 @@ gmac0-rgmii-0-pins {
 
 	};
 
-	gmac0_phy_0_cfg: gmac0-phy-0-cfg {
-		gmac0-phy-0-pins {
-			pinmux = <K3_PADCONF(14, 1)>;   /* gmac0_int */
+	gmac1_phy_0_cfg: gmac1-phy-0-cfg {
+		gmac1-phy-0-pins {
+			pinmux = <K3_PADCONF(35, 1)>;	/* gmac1 int */
 
 			bias-disable;
 			drive-strength = <25>;
@@ -68,16 +78,6 @@ gmac1-rgmii-0-pins {
 		};
 	};
 
-	gmac1_phy_0_cfg: gmac1-phy-0-cfg {
-		gmac1-phy-0-pins {
-			pinmux = <K3_PADCONF(35, 1)>;	/* gmac1 int */
-
-			bias-disable;
-			drive-strength = <25>;
-			power-source = <1800>;
-		};
-	};
-
 	/omit-if-no-ref/
 	i2c1_1_cfg: i2c1-1-cfg {
 		i2c1-1-pins {
@@ -123,6 +123,50 @@ i2c8-pins {
 		};
 	};
 
+	mmc1_cfg: mmc1-cfg {
+		mmc1-data-cmd-pins {
+			pinmux = <K3_PADCONF(132, 0)>,	/* mmc1 dat3 */
+				 <K3_PADCONF(133, 0)>,	/* mmc1 dat2 */
+				 <K3_PADCONF(134, 0)>,	/* mmc1 dat1 */
+				 <K3_PADCONF(135, 0)>,	/* mmc1 dat0 */
+				 <K3_PADCONF(136, 0)>;	/* mmc1 cmd */
+
+			bias-pull-up = <0>;
+			drive-strength = <25>;
+			power-source = <3300>;
+		};
+
+		mmc1-clk-pins {
+			pinmux = <K3_PADCONF(137, 0)>;	/* mmc1 clk */
+
+			bias-pull-down;
+			drive-strength = <25>;
+			power-source = <3300>;
+		};
+	};
+
+	mmc1_uhs_cfg: mmc1-uhs-cfg {
+		mmc1-uhs-data-cmd-pins {
+			pinmux = <K3_PADCONF(132, 0)>,	/* mmc1 dat3 */
+				 <K3_PADCONF(133, 0)>,	/* mmc1 dat2 */
+				 <K3_PADCONF(134, 0)>,	/* mmc1 dat1 */
+				 <K3_PADCONF(135, 0)>,	/* mmc1 dat0 */
+				 <K3_PADCONF(136, 0)>;	/* mmc1 cmd */
+
+			bias-pull-up = <0>;
+			drive-strength = <21>;
+			power-source = <1800>;
+		};
+
+		mmc1-uhs-clk-pins {
+			pinmux = <K3_PADCONF(137, 0)>;	/* mmc1 clk */
+
+			bias-pull-down;
+			drive-strength = <21>;
+			power-source = <1800>;
+		};
+	};
+
 	/omit-if-no-ref/
 	pwm0_0_cfg: pwm0-0-cfg {
 		pwm0-0-pins {
@@ -744,48 +788,4 @@ uart0-0-pins {
 			drive-strength = <25>;
 		};
 	};
-
-	mmc1_cfg: mmc1-cfg {
-		mmc1-data-cmd-pins {
-			pinmux = <K3_PADCONF(132, 0)>,	/* mmc1 dat3 */
-				 <K3_PADCONF(133, 0)>,	/* mmc1 dat2 */
-				 <K3_PADCONF(134, 0)>,	/* mmc1 dat1 */
-				 <K3_PADCONF(135, 0)>,	/* mmc1 dat0 */
-				 <K3_PADCONF(136, 0)>;	/* mmc1 cmd */
-
-			bias-pull-up = <0>;
-			drive-strength = <25>;
-			power-source = <3300>;
-		};
-
-		mmc1-clk-pins {
-			pinmux = <K3_PADCONF(137, 0)>;	/* mmc1 clk */
-
-			bias-pull-down;
-			drive-strength = <25>;
-			power-source = <3300>;
-		};
-	};
-
-	mmc1_uhs_cfg: mmc1-uhs-cfg {
-		mmc1-uhs-data-cmd-pins {
-			pinmux = <K3_PADCONF(132, 0)>,	/* mmc1 dat3 */
-				 <K3_PADCONF(133, 0)>,	/* mmc1 dat2 */
-				 <K3_PADCONF(134, 0)>,	/* mmc1 dat1 */
-				 <K3_PADCONF(135, 0)>,	/* mmc1 dat0 */
-				 <K3_PADCONF(136, 0)>;	/* mmc1 cmd */
-
-			bias-pull-up = <0>;
-			drive-strength = <21>;
-			power-source = <1800>;
-		};
-
-		mmc1-uhs-clk-pins {
-			pinmux = <K3_PADCONF(137, 0)>;	/* mmc1 clk */
-
-			bias-pull-down;
-			drive-strength = <21>;
-			power-source = <1800>;
-		};
-	};
 };
-- 
2.34.1

