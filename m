Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467845;
	b=HO3omZTWjndepQ9PLWGvQLP3He9qNrNiujOzeuLLD8gXMVWapayAms4NoPn7xqjQl85g
	 GDz4A/XIY4swG9S55oFxYwgo9THleiCASGlKd+JGrw73W/Dwu2C4HA2IJaquBRZqqcM5z
	 81TORjSMxqwOEZ8c/ORX7hkgBNSW+1ZY0DbYQBWQy9j/Jg6X7gW/DWtU4XU+JVAstcvV0
	 5gB3G65WitJ76ffw7uL/+7NBTY1M+l4kzAOQKKc/3HqLI7vFqpXbYHrPOZBJ1gqNgOBS5
	 gLPpmNiCH3iITbbACqpEOpvcGA6h+IfdlrKw6LyII418e7v1+KYA+8qzHSqvXxgs7ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467845;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Message-Id:References:In-Reply-To:To:Cc:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=frOTBs4vTvZhv+K7d8EUrCZT05GVv8pFgz+eEDsZQbc=;
	b=wCQosL9FFRE563IQBbw6IvN/Atq+EtMyIVKxxkllCZ3u5IclwiA9BCCANGdpalLtTRyX
	 V2MssDaU7hre6jaaohMVdp+lRRx9VqfTBwu5/4CysRWUYq9CffBXD95Q4A8MqEstwpJQs
	 bGqJmT2/6x464oiNY5EZAQ4rLkUayFKxfmoU37mHaNYHbNBCNpAqrBdnMgsKaz6kdFxVF
	 cJkBdHHRKkRPIg3F3L9kPW0gRYch3oEUosa9mqQ+nBcZE1UgzwnkGIsWZuQRAArxFJFzj
	 Pz+85miXs/Yl88FvWerYSjSgIrwIcIl9fOyu6TsNW2sJjqfTNL7AHKFEjsmtL0pchhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jBqPEexa;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C86C606A697
	for <spacemit@lists.linux.dev>; Mon, 28 Dec 2026 14:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C86C606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jBqPEexa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798467843;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=frOTBs4vTvZhv+K7d8EUrCZT05GVv8pFgz+eEDsZQbc=;
	b=jBqPEexarpSxd6QOjU1JfYiD2eJiiWJf6BAFw2kFs57Jd4KlY8/DGT6oOFmKWCZQ6CAs1L
	Au09rpm3AhwtJgZ5lRTv3Me6UXLg/QKpiSKEVJpgVmyum9dQL1OyTag6NV74qt+woc/PBM
	dNARC27pPFEhUAJc++jnC/o7aNvXA5E=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-310-YvOza2aFNpuT72t19ntzJw-1; Mon,
 28 Dec 2026 14:23:58 +0000
X-MC-Unique: YvOza2aFNpuT72t19ntzJw-1
X-Mimecast-MFC-AGG-ID: YvOza2aFNpuT72t19ntzJw_1798467836
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 3067A1956095;
	Mon, 28 Dec 2026 14:23:55 +0000 (UTC)
Received: from ipedrosa-thinkpadx1carbongen12.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B6C121956088;
	Mon, 28 Dec 2026 14:23:50 +0000 (UTC)
From: Iker Pedrosa <ipedrosa@redhat.com>
Date: Mon, 28 Dec 2026 15:23:16 +0100
Subject: [PATCH 5/5] riscv: dts: spacemit: k3-pico-itx: enable USB-C
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
In-Reply-To: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Inochi Amaoto <inochiama@gmail.com>, 
 Junzhong Pan <junzhong.pan@spacemit.com>, 
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Iker Pedrosa <ipedrosa@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: uAd12MqlQttxbXyXPBefkwbnNzqvzR-JOmO4ixZ_sJQ_1798467836
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Enable USB Port A, the board's USB-C data connector. The FUSB301 CC
controller drives the orientation mux autonomously through its DIR pin
on GPIO86, so no orientation graph is needed. Until the CC controller
gets a driver the port is limited to peripheral mode at high speed.

Mux GPIO86 to its usb30 drd dir function. The group sets no
drive-strength on purpose: the pad is an input, and setting
drive-strength makes the pinctrl driver rewrite the bank-wide IO power
domain register (pins 76-98), which the pcie0 perst and clkreq pads in
the same bank require at 1.8 V.

Tested on the board: the port enumerates on a host PC as a high-speed
mass storage gadget (0525:a4a5).

Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
---
 arch/riscv/boot/dts/spacemit/k3-pico-itx.dts | 19 +++++++++++++++++++
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 13 +++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
index 18d299b0f7fb..3a072090ae88 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
+++ b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
@@ -375,6 +375,25 @@ &usb2_phy {
 	status = "okay";
 };
 
+&usb3a {
+	phys = <&usb3a_u2phy>, <&usb3a_u3phy>;
+	phy-names = "usb2-phy", "usb3-phy";
+	maximum-speed = "high-speed";
+	dr_mode = "peripheral";
+	status = "okay";
+};
+
+&usb3a_u2phy {
+	status = "okay";
+};
+
+&usb3a_u3phy {
+	/* PHY copy selected by the FUSB301 DIR output on GPIO86 */
+	pinctrl-names = "default";
+	pinctrl-0 = <&usb30_drd_dir_0_cfg>;
+	status = "okay";
+};
+
 &usb3b {
 	phys = <&usb3b_u2phy>;
 	phy-names = "usb2-phy";
diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
index 94b9d6698265..81dd3702bed1 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
@@ -821,4 +821,17 @@ mmc1-uhs-clk-pins {
 			power-source = <1800>;
 		};
 	};
+
+	usb30_drd_dir_0_cfg: usb30-drd-dir-0-cfg {
+		usb30-drd-dir-0-pins {
+			/*
+			 * Input pad: no drive-strength on purpose, setting
+			 * it would rewrite the bank-wide IO power domain
+			 * (pins 76-98) that pcie0 keeps at 1.8 V.
+			 */
+			pinmux = <K3_PADCONF(86, 6)>;	/* usb30 drd dir */
+
+			bias-pull-down;
+		};
+	};
 };

-- 
2.56.1

