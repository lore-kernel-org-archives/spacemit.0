Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844371;
	b=Ue0WDxteAjApQeFNOxIHytHHQ4tqZSs1J8m8qWbkDtHeMwzNQJ2ZxRuc1vh5r1LUlE+F
	 OrkeL5wSx6v6j0t6rxnv1Ndcwm/+JXMoj2n1ddk+l7HGariWuRa+kuljA0HhW/nq+NcqB
	 PFBjCWCxtdurW+DjgLpRU5jO42sHE2qS9G6QF1sswNetOxNU4agDyFiV9YJYgKxWXSYUu
	 XAaPZn2ROS6jCNdZiFlBxC9vHgUKPClvw1GnlxoySiHg7n65TsyQR9nKhmCD9kpzm86uj
	 645J27b7CP7GHbOK33NEEMWO7/ny7D/fzw1J/HyOagvz95AAXmNOK+U6qJxS4ksi6ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844371;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=IHpuEYhmnKWZ0ueBm6q9XgRlHxXD3V2U7AviUqK31YE=;
	b=iGpWRtE0kbOZ5Wqc4M1jKn6hYYc4byNXu61GN6ZtKVCrUkIY1+oV41oPx9R83ZIX2mlp
	 pzPKENkozuCzJI9+x4qF6HvMMEszvZw2YBcGv5bUcaCxD2B2o0UtJd5LmC1vVCsH7QtMJ
	 Zp8UxA0x7gkaj1+DpNGmyuOV+WB8jkjNUmbD76dcMBhDRLGtVlWtbNig5qbp/WYdUIBsv
	 IEuekptPuat/UGAqy2OQe6a4VDrBQdRZ7PNJ8k0JaUQZUq6K2F3WKo9M0ovUUHidlnA2c
	 RszhC/35OeucP66DWi6DIeUeOj54HPqrS49xXx3ZSkLmzYN30XSRLeHT03au9+5t0nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UFEz34t2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E399606A330
	for <spacemit@lists.linux.dev>; Wed,  9 Dec 2026 19:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E399606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UFEz34t2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796844371;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IHpuEYhmnKWZ0ueBm6q9XgRlHxXD3V2U7AviUqK31YE=;
	b=UFEz34t2M2m5LFLxOzt3NcYgxsMsvV1n7Bb2j5xarlGhh4ZTAfdboGzPvCw8iRRk+/BpiW
	KTQep8ILkmvwUlZRHIPEA6aE6kXFuNYk7Nacn0EPqupMyTRve/AWjXNFXtNH5HBesk60y9
	bIabl/tOzmGGtXQHykS9no+hWMMQ4UE=
X-MC-Rep: binary re single
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-39-8iD6_mMBMK20iwyrsP5w_w-1; Wed, 9 Dec 2026 19:26:08 +0000
X-MC-Unique: 8iD6_mMBMK20iwyrsP5w_w-1
X-Mimecast-MFC-AGG-ID: 8iD6_mMBMK20iwyrsP5w_w_1796844368
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f1f2fafeaso196472385a.2
        for <spacemit@lists.linux.dev>; Wed, 09 Dec 2026 11:26:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844368; x=1797449168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IHpuEYhmnKWZ0ueBm6q9XgRlHxXD3V2U7AviUqK31YE=;
        b=1DYnE04uSoy3PenpJodleLtsnthnZXX1Ubd3wOlwG2Rl518PJa8gLkuKf703OmT07W
         w76iM7Aw9NT00fU5tJ67FSfJf9uaIRvzuI+2Mgrt6lw322szoVkL8SyVL2XCgs5iJdAE
         mO6B2RTusqY30Q6CE33yjdAZzsyXJVj6Vzb1ulzHU/7hZp/S3pZ8ln09wN/TKgrWFAUH
         7OKf+qYn0ATnqzfNmkpzgZA2617bFXrwirBZelCyUVnlMUue0ACHzehQ3CYeWEu6EWFT
         VGY/UFzMZZZFpb9FdaaRIDkKST/QhTDagEcnoA/APTE5HhcuQxqh2fu8xDeGGvN5G3TV
         t0Zw==
X-Forwarded-Encrypted: i=1; AL+hErHznUatjgaMtDGYmXzvlP7nqFhVNVg3kSnwY2H+jnE07Gz41Dv7kFLbiHSDrcVsZRcxLti3SHdKcA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/3TVQzR9UJI1xEnpFPLB0ajHP1sbk76kZQjvroexmXHHN5/v+a
	aUoXtyW+051oUdDwYkZAMgoBQiWzrN9GaZRuG1PYrEaRcoUjqCln8nIrf3yEAb7/TLUGzGW/EXJ
	fgQAZZXwKCjLH2gFyUyZIHNaMY0WeZxHo8VUjfW0E9lJRiGvs6WfZiB6vmtv8
X-Gm-Gg: AZFdTZejxmwkCluvnDKSH6RjDk8N6RSUAsyMgcToFli5p5yNS/O98EkPNVZmJPiGE7u
	iBf57gO07UUBCcqygNk4VffPnrg2v3Iuuw7FTZIeBMC2WEcLwRL0lMww0In3MVDcEIVlxvycV6Q
	GSAPKVmxXUZxZ4iI0Nw9r3TK2rF/KCX51kvZRoxL2JFV9vNIZ3rqrx1fh9d6QvDCdebNz7p425V
	/qJUXi5zKuNMgKPJPEQOrOeEy9P7mRhYDOGDfgifzIjf6PNSY7GCpaLllJKXQoPh5APU/GJR03Q
	ggEkXv90ZCkHYt7qNnD32XHkgf1FBPxgfyqDyYFHqn60eTe7xLWpJoP68asNtfNiWqZcImuNjge
	VY4zNmY9e2dgxaiw2F+b7FwiB0NSj7IqxW+pKku4PMrl11kuCIljBya7dSSvpm1m4xTZ5Eliai/
	pEpaQWvkrLyfgXKPCklw==
X-Received: by 2002:a05:620a:440c:b0:949:73f3:840 with SMTP id af79cd13be357-94ac2f589fbmr675197485a.27.1796844367869;
        Wed, 09 Dec 2026 11:26:07 -0800 (PST)
X-Received: by 2002:a05:620a:440c:b0:949:73f3:840 with SMTP id af79cd13be357-94ac2f589fbmr675192285a.27.1796844367262;
        Wed, 09 Dec 2026 11:26:07 -0800 (PST)
Received: from jberring-thinkpadx1carbongen13.redhat.corp ([2600:1700:f361:20bf:7f3b:b380:d0a3:dad4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4331d07sm251683185a.6.2026.12.09.11.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:06 -0800 (PST)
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
Subject: [PATCH v2 2/2] riscv: dts: spacemit: k3-com260-tq: Enable PCIe
Date: Wed,  9 Dec 2026 14:24:08 -0500
Message-ID: <20261209192408.2214327-3-jberring@redhat.com>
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
X-Mimecast-MFC-PROC-ID: YDrgpDKY4fQvC-53O07Ns5n4Ndao4lSaYr1LmCT4New_1796844368
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Each module of the SpacemiT K3 Shelf cluster server has one M.2 M-Key
slot offering PCIe 3.0 x4. Enable it.

This system does not use the K3 combo phy for USB or any other PCIe
devices.

Signed-off-by: Jennifer Berringer <jberring@redhat.com>
---
 arch/riscv/boot/dts/spacemit/k3-com260-tq.dts | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts b/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts
index 758347f30b3c5..e2c4fedee9b7c 100644
--- a/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts
+++ b/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts
@@ -17,6 +17,33 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	reg_pci_3v3: regulator-pci0-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "PCI_VDD3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&gpio K3_GPIO(73) GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+	};
+};
+
+&combophy {
+	spacemit,apmu = <&syscon_apmu 0x10>;
+	status = "okay";
+};
+
+&pcie0_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie0_1_cfg>;
+	num-lanes = <4>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_pci_3v3>;
+		phys = <&combophy 0 PHY_TYPE_PCIE>,
+		       <&combophy 1 PHY_TYPE_PCIE>;
+	};
 };
 
 &phy1 {
-- 
2.56.0

