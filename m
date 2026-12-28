Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467841;
	b=DB3L4Za9ogBYu895VNiSg+OLo/CH71AJ28vVAdvlzt8eevmAoC3HEFZz2O47BRps8Qrx
	 00ZBBBsRX8xO38N4mE3sLgZDQlcVHNhpzHLrFt7D8ylftnwgIf1oMYzd5ssgxKSpj4aIj
	 iNqckt9ExnOTpKMBqL0FXJk9kRcBiMNYDoCllJ73srP/bK+BAWpoO5VWT3L3LAcTLC9/v
	 L2jJzDjRB540cS4gOpFObjevwfd9/KI+XxO3D9aoZV92eJhZUuM8/tuEMwsTtvHsi0DX+
	 5dQmY7MVZ0pKptAniQG+qCmKWfh2GWhZtXwiK2pZs51SImUbv4Q1ha7S4ZMdkzC2q9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467841;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Message-Id:References:In-Reply-To:To:Cc:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=d2fyMT/wCBt+ihUnMQmMstp64Mt0IRnws/HPwvvvrSY=;
	b=vczQkZPdD+PLfKDoEMVtsTWrebgkxrRekwZrwQlDrT0KMJs9vp7BLINfrLSVvJFCBWLh
	 2wAabLc17j+L5ZRCr74hfW0c4RfMd0gdeFfRdFiPz3kXmYe7iseHUjZOs4jrnkXZVmFxU
	 tWqdvOKGoo98AHd+ekkE5s6i+BhA4M9H/f3Wqgfrdm0bjD7gm/a2fsb02S5vxttNDNu9c
	 e5AZLX2/IOaYSk4BC0I2hgWlkHuD3CESg7bbS97dK22qhXvKyrGCeP5oJlZmN1jVr3O1B
	 UkNFkJYA7oqpp6qz93InDZP93G8sK03i6fzSw1rNluLUpaEn+4Qpw4LpTKSlSD8Gn4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eE7MEXZq;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AAC606A689
	for <spacemit@lists.linux.dev>; Mon, 28 Dec 2026 14:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30AAC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eE7MEXZq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798467840;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d2fyMT/wCBt+ihUnMQmMstp64Mt0IRnws/HPwvvvrSY=;
	b=eE7MEXZqfJqsPay2uSNuvitUNSUZqgpe5NEkyf/wqflj2r601IjYXpEGd2JoUZWWn917/U
	ElGGF8YfUyuuqq0c40fnPGy3kiLs04v07nZdqpMUHWOn6DIqByrA0s/tEJQZRWdRN8hOJB
	PXBzvnF636r1L2BRlfU2hwnYm+hhc00=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-54-mMK8oO2nNeGesmr5ZpM98Q-1; Mon,
 28 Dec 2026 14:23:53 +0000
X-MC-Unique: mMK8oO2nNeGesmr5ZpM98Q-1
X-Mimecast-MFC-AGG-ID: mMK8oO2nNeGesmr5ZpM98Q_1798467830
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 545BF180047B;
	Mon, 28 Dec 2026 14:23:50 +0000 (UTC)
Received: from ipedrosa-thinkpadx1carbongen12.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0B1B81956088;
	Mon, 28 Dec 2026 14:23:45 +0000 (UTC)
From: Iker Pedrosa <ipedrosa@redhat.com>
Date: Mon, 28 Dec 2026 15:23:15 +0100
Subject: [PATCH 4/5] riscv: dts: spacemit: k3: add USB3 Port A nodes
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261228-usb3-phy-driver-v1-4-afedf9d632da@redhat.com>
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
X-Mimecast-MFC-PROC-ID: BZiz_cawO4a2GvuyTPgQWmBh6CW6BboMEF0Dk0jCpfQ_1798467830
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Describe the DWC3 controller of USB Port A and its USB 2.0 and USB 3.0
PHYs. Port A is the dual-role port behind the board's USB-C data
connector; its SuperSpeed PHY is dedicated hardware outside the
PCIe/USB3 combo matrix and needs its own driver.

The node is based on a patch by Chunyan Zhang, which was withdrawn after
testing showed the port does not enumerate at high speed without a USB3
PHY driver; the PHY node completes it.

The snps quirks match the usb3b/c/d nodes. The phy_type property is left
out because the dwc3 core never parses it.

Link: https://lore.kernel.org/r/20261105103125.2727341-1-chunyan.zhang@linux.spacemit.com
Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 38 ++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index a6a8c4fab84a..e1ff0f653e34 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -882,6 +882,44 @@ gmac2_axi_setup: stmmac-axi-config {
 			};
 		};
 
+		usb3a: usb@cad00000 {
+			compatible = "spacemit,k3-dwc3";
+			reg = <0x0 0xcad00000 0x0 0x10000>;
+			interrupts = <118 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-parent = <&saplic>;
+			clocks = <&syscon_apmu CLK_APMU_USB3_PORTA_BUS>;
+			clock-names = "usbdrd30";
+			resets = <&syscon_apmu RESET_APMU_USB3_A_AHB>,
+				 <&syscon_apmu RESET_APMU_USB3_A_VCC>,
+				 <&syscon_apmu RESET_APMU_USB3_A_PHY>;
+			reset-names = "ahb", "vcc", "phy";
+			snps,dis_enblslpm_quirk;
+			snps,dis_u2_susphy_quirk;
+			snps,dis_u3_susphy_quirk;
+			snps,dis-del-phy-power-chg-quirk;
+			snps,dis-tx-ipgap-linecheck-quirk;
+			snps,parkmode-disable-ss-quirk;
+			status = "disabled";
+		};
+
+		usb3a_u2phy: phy@cad20000 {
+			compatible = "spacemit,k3-usb2-phy";
+			reg = <0x0 0xcad20000 0x0 0x200>;
+			clocks = <&syscon_apmu CLK_APMU_USB3_PORTA_BUS>;
+			#phy-cells = <0>;
+			status = "disabled";
+		};
+
+		usb3a_u3phy: phy@cad30000 {
+			compatible = "spacemit,k3-usb3-phy";
+			reg = <0x0 0xcad30000 0x0 0x200>,
+			      <0x0 0xcad40000 0x0 0x200>;
+			spacemit,apmu = <&syscon_apmu>;
+			spacemit,apb-spare = <&pll>;
+			#phy-cells = <0>;
+			status = "disabled";
+		};
+
 		pdma: dma-controller@d4000000 {
 			compatible = "spacemit,k3-pdma";
 			reg = <0x0 0xd4000000 0x0 0x4000>;

-- 
2.56.1

