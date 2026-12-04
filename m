Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358109;
	b=DUBe5h9H3l/o21E1Yj/NC6oYPJtSWszeGykF+TbrQRsNwCx+5CzXeJkdNCl3HSicMsk4
	 k6zo8IST1MGQEDoheI1u3RxH6sQ4uLl8QnY0DwwfKySE0glyISCgtpflqQ+mhq6BLJifu
	 l49zw1LvL/Q2svEVmZeORyaxUxK8jdL5lXujXReyw8ez/zghGYvj1MTUq5S53yNVOGFzu
	 uSAAqhaoaxgsn6eXoFKTFQWof3CYD8PIVghYJbP7yPcdKz9Z7R2VNGrVB71mwagwcBVfp
	 MUbTw1sL7st4srHe8e8mDPiZTBCU8AIZ2I22JblexjieO5ojG2OdEe2KaJ5i/IYosnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358109;
	h=DMARC-Filter:DKIM-Signature:To:From:Subject:X-Mailer:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding:X-Lms-Return-Path:
	 X-Original-From:Content-Type:Message-Id:Mime-Version:Received:Date;
	bh=IX6MHTAc/+vOFyQBEn4vf/UcY8Ku65Wj2bER/KlQTXo=;
	b=32gX9XclDUmRhgHwJOGdcwU3ZFyL7pDxuZKLVNeA8tp9lTLcjWicv7y6EHw3gotxl4eM
	 SPUK2BBWSkgMOWTIfc0pywuF2C1o/TxE2/RGEEr0n8J+bSX1eOvL35zsdJ720+XCrKKjn
	 z7oL8mH1uHCg4MWsLizxL7uc6rXMaogbT0uDP5eoYyfzKRd34EbBzuGVOEe2cx2b0TB6P
	 AMpEbPKM/tCSNLyZQ99fwF1xuauH4EYtIdjY8G+zsaksufiP8uv9kKtnJY6qPtHYi97AC
	 9VoV9VotULlGd441I+f0ZvQVfjCTg9iioaSCyWtAu+pS/0j9cZao8yu0bZeBg13FAxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=m4qRbn7X;
	arc=none smtp.remote-ip=209.127.231.39
Received: from va-2-39.ptr.blmpb.com (va-2-39.ptr.blmpb.com [209.127.231.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23D6606A698
	for <spacemit@lists.linux.dev>; Fri,  4 Dec 2026 04:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23D6606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=m4qRbn7X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358101;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=IX6MHTAc/+vOFyQBEn4vf/UcY8Ku65Wj2bER/KlQTXo=;
 b=m4qRbn7XSKSFCd1n+FQVcG4FvwOiEf/jUxHs951pUBbDi8POaUKg2lIonx7Ao0lMZ7pH84
 YWXuPatEu2UzPSil2hfqSE6/UEiBmeTcziry0f6nIK+Es+ikfJLDt2EE33kqd5XOO0hLjQ
 mxeG1nn6Jd0rkWWeIaO7xeEpVBn7KA8XiFfUBdx4mDNmdYHjMp/JnpD+a7ZZ0VJk89hUFb
 aeuEYOdY2GsU74f3kfeCnLTRdHS5XhvVzn4lyjCOxW2xDd1EsU20z45WWSsI+NYvIt9UJa
 zBwNujfTRmXZo5nxQMF4jzZwINn/tMJtdYFhUT+mYnOjA2Yzt6b1mv1DcUZAVA==
To: <linux-kernel@vger.kernel.org>
From: "Wang Yang" <yang.wang@deepcomputing.io>
Subject: [PATCH v2 11/13] riscv: dts: spacemit: Describe the K3 eSPI controller
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
Cc: "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Yixun Lan" <dlan@kernel.org>, 
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>, 
	"Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	<devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b123fd3+ca5610+lists.linux.dev+yang.wang@deepcomputing.io>
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261204042112.2985112-12-yang.wang@deepcomputing.io>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Received: from ubuntu.. ([183.23.101.24]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:21:38 +0800
Date: Fri,  4 Dec 2026 12:21:09 +0800

Describe the controller resources and corrected link properties.
Require explicit MEM1 configuration; retain the BSP value until vendor
register documentation establishes a different interpretation.

Prepared with OpenAI Codex assistance.

Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 30 ++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8c..88a265973d13 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -648,6 +648,36 @@ gmac1_axi_setup: stmmac-axi-config {
 			};
 		};
 
+		espi0: espi@cac8c000 {
+			compatible = "spacemit,k3-espi";
+			reg = <0x0 0xcac8c000 0x0 0x1000>;
+			ranges = <0x0 0x0 0x84000000 0x1000>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			clocks = <&syscon_apmu CLK_APMU_ESPI_SCLK_SRC>,
+				 <&syscon_apmu CLK_APMU_ESPI_SCLK>,
+				 <&syscon_apmu CLK_APMU_ESPI_MCLK>;
+			clock-names = "sclk_src", "sclk", "mclk";
+			resets = <&syscon_apmu RESET_APMU_ESPI_MCLK>,
+				 <&syscon_apmu RESET_APMU_ESPI_SCLK>;
+			assigned-clocks = <&syscon_apmu CLK_APMU_ESPI_SCLK>;
+			assigned-clock-parents = <&syscon_apmu CLK_APMU_ESPI_SCLK_SRC>;
+			max-frequency = <20000000>;
+			spacemit,pr-mem-base1 = <0xcac8c000>;
+			spacemit,io-mode = "single";
+			spacemit,alert-mode = "io1";
+			spacemit,alert-type = "open-drain";
+			spacemit,watchdog-timeout = <0xffff>;
+			spacemit,crc-enable;
+			spacemit,auto-gating-enable;
+			spacemit,peripheral-channel-enable;
+			spacemit,vwire-channel-enable;
+			spacemit,oob-channel-enable;
+			spacemit,flash-channel-enable;
+
+			status = "disabled";
+		};
+
 		eth2: ethernet@cac8e000 {
 			compatible = "spacemit,k3-dwmac", "snps,dwmac-5.40a";
 			reg = <0x0 0xcac8e000 0x0 0x2000>;
-- 
2.43.0
