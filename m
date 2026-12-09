Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844370;
	b=ANIzG+DZ/7XF4Ah/PoOzPbcarKJ6ivwVOkHaecAXSTLnlquqiZQe/xKlcNhM6K5A8UmJ
	 5ib3XIrOtziMfMqPLhJEsfbBNH5Nf8Rsl9Lc2KbLQof3Umd6Vp273xam8owZs3SJWfGWC
	 9hcgoXuRq6agrWWLeN+7JPirkPzLYSikGLRHEIDOQNEuGNG1r8SPH/WEXZ3qPkTtwoUDF
	 eaMd7+i/4iaqz6X2Jv4MK4wYANOSYbUTM4oT8IX9BoODV3b8XuGFzq0mnCdwBIT73CWBS
	 IQZkS4QqCq2VgjUHfKF2JsX2cuVMZk/arkLihafnm5wOYOGJHoIRaV3m2ET5dH7y7uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844370;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=rwgHxNs2yP60G0EKECWYS1069SpfPPOwXB9PytKF3Cs=;
	b=B1F4kmZndzrKvnRFtNPQNshYz0/c0znztBaQCmwxREDadK3vhpf2CP0entV014wscdK/
	 2sQysgyClPMUoB1rJaZio+GCioG0d2cUuiHYIy3K6uvX3AEucU3qb+cPBpfsVqU4bgyYL
	 olfFzw/ydYu8YbvStIKf4Rib1TFm7cdAeEXHKln96oRNn7MQr5NKv8tx+13V5r9U1Cv0T
	 8j12xL4gtmr+3fM2o5q7pLyGAeyjoPwHSSCB0GFgVkk9siMRzzERQc7GBlesdFP3jD0lY
	 qMqprn3EN87A+6VwxJIx7GWJb++ZZVlOri8ofdv8hCm1CRE1IomNTkVlsUtvq2bPxkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Jzo/SdHF";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB37606A329
	for <spacemit@lists.linux.dev>; Wed,  9 Dec 2026 19:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB37606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jzo/SdHF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796844369;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rwgHxNs2yP60G0EKECWYS1069SpfPPOwXB9PytKF3Cs=;
	b=Jzo/SdHFIFyk3kbBM4K6sv7r2FFI7MK+tJ8CfHnE5Wfoh6yY03+YE1NRaCSxd9a9UlH1we
	FdOMtCp1LGaQsAlArC0TFu0fG2ImzTaMq8bChwdiZcSjkTCHrFxdgdo7xOYnJT8HWzX+D3
	jHNBRJEktLscU+C3b2PZhm/u/h70Q4k=
X-MC-Rep: binary re single
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-582-rBbpDoSSNKGOOG4WTE-_DQ-1; Wed, 9 Dec 2026 19:26:07 +0000
X-MC-Unique: rBbpDoSSNKGOOG4WTE-_DQ-1
X-Mimecast-MFC-AGG-ID: rBbpDoSSNKGOOG4WTE-_DQ_1796844367
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so308918385a.0
        for <spacemit@lists.linux.dev>; Wed, 09 Dec 2026 11:26:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844367; x=1797449167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwgHxNs2yP60G0EKECWYS1069SpfPPOwXB9PytKF3Cs=;
        b=19BQNOfzn2OTNja7mcS0F6dubGHsdQzLL7xPxQbIC6vzDvAguc+5ZlX9meIjtPO5Tt
         M8UqY+W5mrSJ2byHJEUb/K7ZvkGUnx0c+4moijNdmi71kqzQH3Jk0Bxq17v/q+48ePJk
         AvoRlriZqzp1frdb1FbwsPENFe68YxYlMdvJpMm7tjeA3b7cQiN3Lv+1W1851uoHUHYC
         IbwbC8y8tYKQNEE/AS/OOq2ym44IrskRTdGdQzci1wELCtIpXovaXrYdMYKD+W04IuQx
         2i5qvYJoFltVf0Oi46bhJyn/A2ZhcztYopQP8+ZhPDEToB7LaN65080R65mpEg8KjoB+
         5sCw==
X-Forwarded-Encrypted: i=1; AL+hErE3gpUkDJDPGK3RK6cdhvrUPKysPt0+FVASuB/qy9lBxQzNLeq1fefVh0lV7ITWQrAeJz8o1eY9GA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9fyw7bEYH1fWfbRf6rfuVluPEJZHIMOGzg2KAoZp3dHTygQHhA
	X0C+krp2jMHyYBFsExxIR1zvYB5AhmtsRTNin4+d0VXX3Ta9PAIVF8JyjCjkcdgAGj1iiLhqNnq
	1YatgSH6//POWdlwl+pr0zIiIADUCW0IUOhMFUrtogJguVg7ztmt4Ev1k8Eho
X-Gm-Gg: AZFdTZdhxro2NrIHzPckEFNS/qSsCk8H30EEcn109aKLYEcVQa0owLiXGxpZGOwmDuP
	YB6tf75QWdRZBCNL80Cl6g572FvB9oIpnUNC4SPnLQcEfOyYlANXVME2ZvBusIjUTyoB3IGHfTP
	luf5mDej2/1OEJJmtvSZ9hRbjWar7x0919BkqXftuGkgpqRPjBi3e+wDSVH4ooF65xhKnL+Edh4
	Ngq9rgEW6DqT/KIzrTbEfNr9+Dm0ZPTUG+DcicKGwP/kUhOkJzizmyhV3WN8lCUZHd6Qy2uIS2s
	P3r3af/uPJ23F6VKSsyLlTFWd5sEme6hOusck35iywn4JEOjKoVlwFq2LYBIcXImrkUIhveTE3L
	/dgAxUfvSBfHFvCZm/yxokEIaEeKL+/1Oiza+g6SD7Btcq9KBZyXjjCZQPV0SmrOw3nR0u29MVm
	JbzdFjZy5Y2r69qMn63w==
X-Received: by 2002:a05:620a:29d4:b0:949:6fd4:354f with SMTP id af79cd13be357-94ac2f2fd88mr709482285a.18.1796844366594;
        Wed, 09 Dec 2026 11:26:06 -0800 (PST)
X-Received: by 2002:a05:620a:29d4:b0:949:6fd4:354f with SMTP id af79cd13be357-94ac2f2fd88mr709475785a.18.1796844365949;
        Wed, 09 Dec 2026 11:26:05 -0800 (PST)
Received: from jberring-thinkpadx1carbongen13.redhat.corp ([2600:1700:f361:20bf:7f3b:b380:d0a3:dad4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4331d07sm251683185a.6.2026.12.09.11.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:05 -0800 (PST)
From: Jennifer Berringer <jberring@redhat.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jennifer Berringer <jberring@redhat.com>
Subject: [PATCH v2 1/2] riscv: dts: spacemit: k3-com260-ifx: Enable PCIe
Date: Wed,  9 Dec 2026 14:24:07 -0500
Message-ID: <20261209192408.2214327-2-jberring@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192408.2214327-1-jberring@redhat.com>
References: <20261209192408.2214327-1-jberring@redhat.com>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: TcpTiXhzfahw07hHhAsrP0rE18wmqeZnMZEm9O8jXvw_1796844367
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

K3 CoM260 Dev Kit uses PCIe for three M.2 slots:

- M.2 M-key 2280: PCIe 3.0 x4 (pcie0_rc)
- M.2 M-key 2230: PCIe 3.0 x1+1 (pcie3_rc)
- M.2 E-key 2230: PCIe 3.0 x1 (pcie4_rc)

The M.2 M-key 2230 slot is connected to two PCIe lanes, with lane 0
on combo phy 4 and lane 1 on combo phy 3. The K3 combo phy cannot be
configured to use these as one PCIe 3.0 x2 device; treat this slot as x1
only instead.

Signed-off-by: Jennifer Berringer <jberring@redhat.com>
---
 .../riscv/boot/dts/spacemit/k3-com260-ifx.dts | 45 +++++++++++++++++++
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi  | 33 ++++++++++++++
 2 files changed, 78 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts b/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
index c5c5e6d449186..4cb7dfdcf7acd 100644
--- a/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
+++ b/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
@@ -21,6 +21,14 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	reg_sys_3v3: regulator-sys-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "SYS_VDD3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
+
 	reg_hub_5v: regulator-usb3-hub-5v {
 		compatible = "regulator-fixed";
 		regulator-name = "USB30_HUB";
@@ -76,6 +84,43 @@ eeprom@50 {
 	};
 };
 
+&pcie0_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie0_1_cfg>;
+	num-lanes = <4>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_sys_3v3>;
+		phys = <&combophy 0 PHY_TYPE_PCIE>,
+		       <&combophy 1 PHY_TYPE_PCIE>;
+	};
+};
+
+&pcie3_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie3_0_cfg>;
+	num-lanes = <1>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_sys_3v3>;
+		phys = <&combophy 4 PHY_TYPE_PCIE>;
+	};
+};
+
+&pcie4_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie4_1_cfg>;
+	num-lanes = <1>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_sys_3v3>;
+		phys = <&combophy 5 PHY_TYPE_PCIE>;
+	};
+};
+
 &usb2_host {
 	status = "okay";
 };
diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
index cb4f4f4e33aff..5289b402487a5 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
@@ -788,4 +788,37 @@ mmc1-uhs-clk-pins {
 			power-source = <1800>;
 		};
 	};
+
+	pcie0_1_cfg: pcie0-1-cfg {
+		pcie0-0-pins {
+			pinmux = <K3_PADCONF(79, 5)>,   /* pcie0 perst */
+				 <K3_PADCONF(81, 5)>;	/* pcie0 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
+
+	pcie3_0_cfg: pcie3-0-cfg {
+		pcie3-0-pins {
+			pinmux = <K3_PADCONF(3, 4)>,	/* pcie3 perst */
+				 <K3_PADCONF(5, 4)>;	/* pcie3 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
+
+	pcie4_1_cfg: pcie4-1-cfg {
+		pcie4-0-pins {
+			pinmux = <K3_PADCONF(76, 5)>,	/* pcie4 perst */
+				 <K3_PADCONF(78, 5)>;	/* pcie4 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
 };
-- 
2.56.0

