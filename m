Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394233;
	b=KQlH10BvZamDDqryUQ3KzeAYXdl6xHKIENRl+2lRaKHT1xzyv+03yyMiIrSw7SOgtvX9
	 fBB3jVtNJuXcK4FP0VUanufpmnLtWpddZNh8zgFeiaz/XJ6qvYK80lE4gdI9VwY2K8x2l
	 92O88bA0BWncZRO+EqOdcrVUSh8DPyvd+KPRVHmJWYd4haz/VskWXzWpve79WOZUlGujE
	 Ez+2a+CytuYxHdnQb5cuXqSS2lpG0Es4yYYjUKRncQiofp22eAARFO7eNHitzK/rfts1z
	 6cGNtdawV6nlW9TL3rtDgyZvik+ulDR28JEuhBxOsDx72dKxvUJRAKZAWg6L8uXoQ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nMOJcKLUKky1KDIdYtngVidC9sndviFHJapv0VKW38I=;
	b=ameVPwDTF45dOevGWO2eqYQ8czkb+wZWqyruUSlVU+Phusy25n4LY/t1KQrqz/iUihiA
	 z5mG2x8NqA6/6557GWz/x7//HxOQMfJYU7mFfih5APscs/wALXy+ptPikqC4wd9p+mE/C
	 4VT4FCbBpxi56xYObqkBfVfoWRmx5opAT40hdQ5B2jYVYbqOeNwzbCTtjDruLF/7oZkeL
	 6r9hfmgJ8Km0rZ/4GQYZhsU/Gc41V35RZtd0H/BF8IRrF9iHz8fF04KMQg3KV4u9nLREW
	 4dCwSD9RetGZCM5Jnhm25oIl7FnAaU8w+aU23kuSwyM0147rndU+BqT4S3Sb0uS7tqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEOQ9hB0;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57300606A322
	for <spacemit@lists.linux.dev>; Fri,  4 Dec 2026 14:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57300606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEOQ9hB0
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so448632b3a.0
        for <spacemit@lists.linux.dev>; Fri, 04 Dec 2026 06:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394233; x=1796999033; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMOJcKLUKky1KDIdYtngVidC9sndviFHJapv0VKW38I=;
        b=EEOQ9hB0JFpEiny9Yt8qvlBLi10cH8dSqxM7VWNLbsW1ipmbxCMan+I39pt0POrV3Q
         J2OwAa/nxIgagCe7WcFG68c4WMHsNACWcY1wtRsId0tie76dfIW1RLWxEBQhFFsER9/L
         R27SxnPx20/dDIBku4fpoaPOLRemNNrZrxZN3G4veXEa/aAWdN0hax7ShCLuuNh2yVbn
         +uS+80/CYXhLmeGikunqnKmJTzMlBV1X3ut/aDFfspP0XoV5aOSMDM7Tho5+v4ow3dhA
         KFMan/hg1AH8eh2ZYW7TohOy49SSHq0dq7KhihpY5leajsm3ESCRYHVaaWcimUHTq7Jc
         4UWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394233; x=1796999033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nMOJcKLUKky1KDIdYtngVidC9sndviFHJapv0VKW38I=;
        b=OixhT2evQIb4VadNk5TCQp/iRMHm2+/wEYd2XMps/juuFHhqeasTKSlPC8JOWO1zlh
         EB8HtFpta31KuVwYel5U6Fmucp8Vihgf4Au56dSduCa49wqtapAxdUWaOa/i52b27Rsq
         s88HQ8X1/yRNU/SnzC/gBlCvhWmxpzBMCB+u9t8VuR5KvmfCoN0quIaedDUvKsp/kWK8
         yfAgx8sBnqXEkBv5rwYnp6cFvtKs639705+CZyvyfbDzpzEyHRB1qwJBjUPDSCWzZN6a
         UEcBrL9e1AOPdDddAs0GIUbSB8OaP4/BSPQcwmFHwXmY9Uc6swF49fDEukAXWw/bophE
         Qk9g==
X-Forwarded-Encrypted: i=1; AL+hErFkr5iUD9vevbFAiucBIjUP8qWcAM19uqeT3kC0vNM76AUYCAmJtiMuARQqN/KH4GCVi/vEfFDWkg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHjSF2/VopqlbDMWyQOi+jbSLIDJjs/0N1Wq+wyKPr8DhY3V3JZ
	nYOCzeGKKqN/AHZfr3SRF5qVI/1gG07udhKKZ61vvIz6y4Er85HHF4dB
X-Gm-Gg: AZFdTZdxzEopSZSXfJ8SvormNg8szTbz1p97j5308dtzyzBe1i+OkSNsvTAr9gmg1HZ
	ceHZXaRzLZxTKpyfv1bLDMwlRErqCexsi3AraxLRTd3l2q05vEY8uzIhKmDWrLsnOeI1+nDhZvp
	9grD8N6YBQHf9ZonMc0KbUdpNMgAnJkmpvKexU3v4protXEsh+HtkjTdcR5Nzoe2lu44fFCB2l2
	eHOF2G6A4NbNy54ua1uVfPPDQ/lt4+HiU9ROl371aM2vi2+nA840DRkTCKFN4rnOmDvjcZYVtBx
	ZJz1TZmybsEc+cByE6cRYHs9xmz5m7JmfK43nPzNu7dSbJ74dOE/y3H44wf1r4unSg6U2crLpla
	xQnbnvEwfd2gusw6MnP62vUuBkn+oiSnd6REZk65tbBsmAAu3qi2tVTzKnvqvjtdtm3qeOQ+dIg
	SVqmAF6YA7/KgkfxIwdUsBrdwK/qTLG5i5KLB9txCAIj+2sebWdzMoNZ+E54klM2J8nXfp8czn1
	NKWeekHZ23EnDe63pwNG5Vy1913oV0B64wnKRI88OFA3SgjXVFiJ+RIAveW2ipX0+o42pcykCf2
	IjgZhdsgPVsDH+1b4RIWSL9VPwfzIPA=
X-Received: by 2002:a17:90b:1d0d:b0:3ae:9944:3bf0 with SMTP id 98e67ed59e1d1-3b5e06075cbmr1830116a91.34.1796394232589;
        Fri, 04 Dec 2026 06:23:52 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeb6e33sm1698969a91.3.2026.12.04.06.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:52 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	me@ziyao.cc,
	linux.amoon@gmail.com,
	shuwei.wu@mailbox.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	ipedrosa@redhat.com,
	aurelien@aurel32.net,
	srini@kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature monitoring
Date: Fri,  4 Dec 2026 22:23:12 +0800
Message-ID: <20261204142313.137015-4-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204142313.137015-1-duge1256@gmail.com>
References: <20261204142313.137015-1-duge1256@gmail.com>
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

Enable the K3 temperature sensor controller and add seven polling thermal
zones for the SoC, VPU, GPU and four CPU clusters. Connect the sensor to
the primary and backup calibration cells in eFuse.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index af1a758788ff..a40a278acc09 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -433,6 +433,43 @@ osc_32k: clock-32k {
 		};
 	};
 
+	thermal_zones: thermal-zones {
+		soc-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 0>;
+		};
+
+		vpu-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 2>;
+		};
+
+		gpu-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 3>;
+		};
+
+		cluster0-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 4>;
+		};
+
+		cluster1-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 5>;
+		};
+
+		cluster2-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 6>;
+		};
+
+		cluster3-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 7>;
+		};
+	};
+
 	soc: soc {
 		compatible = "simple-bus";
 		interrupt-parent = <&saplic>;
@@ -894,6 +931,20 @@ uart9: serial@d4017800 {
 			status = "disabled";
 		};
 
+		thermal: thermal@d4018000 {
+			compatible = "spacemit,k3-tsensor";
+			reg = <0x0 0xd4018000 0x0 0x100>;
+			interrupt-parent = <&saplic>;
+			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&syscon_apbc CLK_APBC_TSEN>,
+				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+			clock-names = "core", "bus";
+			resets = <&syscon_apbc RESET_APBC_TSEN>;
+			nvmem-cells = <&soc_rtemp_trim>, <&soc_rtemp_trim1>;
+			nvmem-cell-names = "soc_rtemp_trim", "soc_rtemp_trim1";
+			#thermal-sensor-cells = <1>;
+		};
+
 		i2c6: i2c@d4018800 {
 			compatible = "spacemit,k3-i2c", "spacemit,k1-i2c";
 			reg = <0x0 0xd4018800 0x0 0x38>;
-- 
2.43.0

