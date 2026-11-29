Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963419;
	b=I7PmGE78/IQHPPehf7OTfZ8HpgtFnpsjDpe9kKjoS79pkbu4suqBQguB06HTTU1MrcXV
	 uSrNlvQSKS2K95KIHZloTq67y48W+gyhLrPWJ8KJlNVDy5/+uklzUS7rv/2J65KaYh+yJ
	 MS0wvbMHWrmzLytC+bRouUzuSYojKF/8vCqXXnnLmnvtuTazBvNGzQzfEmkobI7QjutzS
	 QmboHWvq2WQz4MDkjDxXsZ+y0gR/Gz8aSSw4xLpEZ2kjt8j4PqtPbwLXy/Ndka3vI3d04
	 m9lOmfHWWbKOxOH791ota21yoOARADzmapvbd5CL7HivhSCqggRB1Vqfy54yBEpMgog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YtPpwqT0RY3R6ujRgb/ym5DFrcjRWn/+cm9aN5vCi9Q=;
	b=TswAIP8ZKCjEZSr3SQM4jjU0MTsCOdbaN6xYk2mn+EMuKuTr2BGLVczl/UDsQbjRTpA5
	 YDLaqgaQdadWIGgthlS5pYIQfaEg3QcBp4QXn+ypumhEjfPu5rhSryqQPRBUOZCEBFJvM
	 2VdbpM+DpJT+1xyKVa9giWEkC9pBqf7TjBZn1qEIQ7RnftsH0+07Gs2X0lYqyi/p+NO1R
	 F/eGJBbvzj4KqWQoyPsP2AuOuJTQg+aZNATrL72JvbCYlOAVH/abNcRGzNUtGK3yp7nX6
	 IapCgVS5aBi6lnTHN6ajT0CS5huvtzn/aLhpeYZd9OTOqIXViXQPjWBUvFnNHLZh89A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHHA9DQ5;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24188606A329
	for <spacemit@lists.linux.dev>; Sun, 29 Nov 2026 14:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24188606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHHA9DQ5
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso8360449eec.0
        for <spacemit@lists.linux.dev>; Sun, 29 Nov 2026 06:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963418; x=1796568218; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtPpwqT0RY3R6ujRgb/ym5DFrcjRWn/+cm9aN5vCi9Q=;
        b=oHHA9DQ5ZuL7LDT8mefpEq9A8GuBOAVEbmCwR7ROWUaot7mtEHDQTuD4V8ynHvLEpH
         KIfJvI5pRaMIaXPZc6wMkqpvtNrq4Gfwc8AnJiSEE8PaJF8s9FjP29IVs52CmnVoDC/u
         rfukY0q7AOJSlR06KInHEc7mgy5ETIVPg/4cYS3q4PO37jISqlfCbrnXru0e++p9kSj+
         p0XWYYiSeSwpveszdkuxpKX29IrflRtijA5pRqRUB+OsnT/qLfL70hlK2Pi1SEa6atr+
         W3e9nHDAh4G2/ja8QQMvsECir2DztUun2tD7phcniNXGQ9x4fpOIImEt4EnVSOg5BuYN
         YFHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963418; x=1796568218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YtPpwqT0RY3R6ujRgb/ym5DFrcjRWn/+cm9aN5vCi9Q=;
        b=PDwImCVk9vGfxpbzvOGUvGfVSrRKmQGwuvptyqpxPEzd/YAGdcUrwfydq7asWbv12X
         fZDFaCB/+m4lDkeNVwZDlk4NnDaTa38+nefIZ6SdQ5RloGD+44VYppJAe2Bc047HTmcC
         gvgo3D2F0zo07uHNZGVBjXGjUyzoLX5sUmxXh0s2mA17tkeNYe5lkzjsFzhwfapm8VO0
         12yzMkJZmdnUvG9z0JtVmFMdUvZeLpJ5JwuIPA/+/DblcmzOzPZ4n/lKncWyc2Tg8A61
         w2crvEbQ8/qSmWJhmL8QhGPC2C1sVy3jGzcqC1GErxm86/5R1s//MtC27aXHybL2/HhG
         uPIA==
X-Forwarded-Encrypted: i=1; AL+hErEjWJZaBNgoqXW4MYWFBY6uZTVXbxqGdEqfizqEypJ9lP/tZYucdDKjmu8NNpl/myh17fcg6vAzrA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8tKR07ti65qcAtv1ER9rar2yPyt8jHC/rOkM1XDyiZyvycs1bc
	JfiPTPSivI+rLFuLVaCozxH5lsUV3BJvBYo4HGQEejIZ/jv6AQo2LYBR
X-Gm-Gg: AZFdTZf2fEZw0eh0K9r4wrnnVF2l+kBkK939ByuPyfzCIdeU5jCb8mFasJgNltz1gRh
	UIQnFhaiixgxHOCkTgw5TwdoINlWDXU++E/ikDmyw+P4d/r3EYmNCKT2p1/RyemzClIEq/thbC8
	NxTv+ZCPR64kuTXgGG3crbvfO3DcuMS59e1qnfLHiyFKU9BqNsWk/N7ngYKd4CIsEzyl91iqJXD
	v7HjRvddq0k4zNtJZoNe4iCeJ25TyyDN4GYhpcApvJ0H5ZSNoG20vG8ER5Bggo0C3s2Iq+4jT8T
	OG9hwtx4ZTwz++ZU6CGfevs9Dmtb/wy8LSoWeCuLdasSKcB1zyVA0GRkaHiftwRetdBftzaI+/m
	PsFEAJzakmJc+qxz2xTGtrQ3iyLMngo8yxq87CjT18VyH3GAfKHTHilrC8k96RAGL2lCyq4ZOTE
	2vMcMwbEg1tsYO95koCdkD2m6MJ0yxYTK5nxsREHfjfAVeGolqfgz/5mg6L+BdEfWovSgqKqhtT
	ohRiBJYq7MWbyBZmJwoXJyvX9NjXynhYE324AZYZmYsP0jJNCK95B90DXFr3UOYWzjLnfOSqNuN
	DGKmN01JHsbtNdgut0cL3PFESKj0MmAWIAuB8lx++aF7NQFcUpck
X-Received: by 2002:a05:693c:8859:b0:386:b494:864e with SMTP id 5a478bee46e88-386b4948821mr16591052eec.15.1795963418311;
        Sun, 29 Nov 2026 06:43:38 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm17465018eec.27.2026.11.29.06.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:37 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: srini@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	me@ziyao.cc,
	aurelien@aurel32.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH v4 1/3] dt-bindings: nvmem: Add SpacemiT K3 eFuse controller
Date: Sun, 29 Nov 2026 22:42:48 +0800
Message-ID: <20261129144250.3212056-2-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
References: <20261129144250.3212056-1-duge1256@gmail.com>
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

Describe the SpacemiT K3 eFuse controller, its clock and reset, and the
bank-based NVMEM layout. Banks 0 and 7 provide configuration and
temperature calibration data.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
Conor's Acked-by from v1 is not carried over because this version changes
the NVMEM address layout described by the binding.

 .../bindings/nvmem/spacemit,k3-efuse.yaml     | 63 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 68 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml

diff --git a/Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml b/Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
new file mode 100644
index 000000000000..a7c27ed1e3d3
--- /dev/null
+++ b/Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/nvmem/spacemit,k3-efuse.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 eFuse controller
+
+maintainers:
+  - Jiayu Du <duge1256@gmail.com>
+
+description:
+  The K3 eFuse contains 16 banks of 32 bytes. NVMEM uses little-endian data
+  and places bank N at offset N * 32 bytes. Read access is limited to
+  banks 0 and 7.
+
+allOf:
+  - $ref: nvmem.yaml#
+
+properties:
+  compatible:
+    const: spacemit,k3-efuse
+
+  reg:
+    maxItems: 1
+    description: The 0x400-byte eFuse controller register block.
+
+  clocks:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - resets
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k3-clocks.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+
+    efuse@f0702800 {
+        compatible = "spacemit,k3-efuse";
+        reg = <0xf0702800 0x400>;
+        clocks = <&syscon_apmu CLK_APMU_AES_WTM>;
+        resets = <&syscon_apmu RESET_APMU_AES_WTM>;
+
+        nvmem-layout {
+            compatible = "fixed-layout";
+            #address-cells = <1>;
+            #size-cells = <1>;
+
+            temperature-trim@ea {
+                reg = <0xea 0x2>;
+                bits = <4 8>;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 46c416cadacd..0a9eb764ffee 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26525,6 +26525,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/sound/spacemit,k1-i2s.yaml
 F:	sound/soc/spacemit/k1_i2s.c
 
+SPACEMIT K3 EFUSE DRIVER
+M:	Jiayu Du <duge1256@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
+
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
 L:	linux-riscv@lists.infradead.org
-- 
2.43.0

