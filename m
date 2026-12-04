Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394216;
	b=AeXpzlYU5GTEqfRdM3werorNXcqAE9fnfwS0X7Qpe/aWue5D+8V4YO1iVnU19XO+mff3
	 /pVuNa1w7XAeFZAxbyBXnzNpIjbn1eBUJWQaDeY1oFMCnUHEzwTcwMGCd1kW1+Zl6cY+q
	 qxPNyzFkFlvGsbED6TvR58adWsSeoIqK0mGs5NbT9ALWQv9t/BNsjKeldd2vm8iMlZ+pw
	 sHTgjhu0NKP6q+rJjGw/BYjcTbdxpJLPLuCwympHJ1yLWOPCK3Lf0IV6URrMaXZRtaZZJ
	 0LfE7mmSZ1CqO4BKQHDtBo1Gx/5oa3+STnaKlzIuWBi1y4HOIzDG6hqVJtU+ytZh6Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a6/l4B6rn6cIQ4IojHQMgCpoYNWxYb3PcQy6WckYsUg=;
	b=zRuCV1B1FANko3/HjkjxiMUj1qqsPXm67rq3ScDaNgb7mob1XCC0789a/MCspqYANnOL
	 UUXtrS9dklhiy6XC3Txgj6rZNrjdv6hb1zEa2xhXAjKy4V4LRtE7BXEshnM26/gaArboW
	 PGzzj6l2PSQmFVA7gXKzE+obOrhJWSYpRUfNCxuIVhGDniZPqGyoTuYzTVhz1FOR+5zWe
	 5ZwDRnnfS+KoLGVnoQKOwtkYelPIpk4jz/6xRpaqFLbDZ6vLJx8MW/DKTJFG2obaKaj4P
	 GvoYDIfVObVnfneqPm30rl6nPIoZgiDryD94u80kWGdVNEox2vejCE/6E4I5ACyOPCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SiF3kQJm;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C629D606A335
	for <spacemit@lists.linux.dev>; Fri,  4 Dec 2026 14:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C629D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SiF3kQJm
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b2382bf051so532464b3a.3
        for <spacemit@lists.linux.dev>; Fri, 04 Dec 2026 06:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394215; x=1796999015; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6/l4B6rn6cIQ4IojHQMgCpoYNWxYb3PcQy6WckYsUg=;
        b=SiF3kQJmQAWR4p28QolhGIsiyZDSREr9ScpPnfpSwygvX4axjA5iUlI+JK6iZoK+hb
         VIaWeRSNeIJn39EHF/52yXaaXujax0Jlj9VbPURVvF8gK7yKv61ecf4Yd6OLR/DswMzF
         iIePgM5mmfmDlbDguDyn0zjHNjtgmcozlbh2ICYJcpchgAwZdf4+wmvgX6b15S78+jvf
         ptpeG74QN1+AUn6GzVPJ7GTxDzCh1Jq5ei/tLRZtLY3Dut/S9ghd5aMqAM7FHlZ8X/oM
         t3cOa3DXGop6iTsfLDAm2ubvpx2dAPFDNVqNgqfkc+Im4IvrksA8ZCdvgh76DTyd8w+t
         yg5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394215; x=1796999015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6/l4B6rn6cIQ4IojHQMgCpoYNWxYb3PcQy6WckYsUg=;
        b=ncfg13SMyiQDWO+UfHMQiy/d4ROAdAe0DzcQel5+oYm30Ml10TAtFu4JsxREFT5smg
         VdypjnMLdJD1bgFcqaayFXO/7JWppx9lULZNa8pk2Tq327IbQGflWE2A+0ohiVuH+3Mv
         4opKQoTrUoyNytAaS/omREpJVMNSLK+c9YCnYQ/MU4OqyWdyGwm1mvm/jVPn8jQHIve6
         m6HsORjUP4Q5XZDCarAeOyqB9qHWkMXseS5wh5rwYK+Z2lLHPCT0WL4A89rM1+lF9vep
         AdX7ZqgQUbIznmKSy9gj4Sr4Ns2MT9cb3Hbc858ksjg7cfCHk9TLUdnuX1gzH9oSNidR
         xo4g==
X-Forwarded-Encrypted: i=1; AL+hErFgYk5tOhxfTGpHb/du4tTDlVa0cnYFKeWcHqtWl31sQsYMYxablXynvR4LybP7sL5oM4i+XNahIQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGo1Ew6nL0IFXsbCFsh1bJzz6WfQu+7HELiSCamZaWNf+IGUfq7
	Nbd8vPft9S0wHjMdaEs9QxA+7HiRnIJ8nb1xt3wr9YjjY8qX5iT3cDTm
X-Gm-Gg: AZFdTZcEOd5W0j7q7hKQiEn8T37YRE1vsVOSRVCCKIbl/q7BgTK6LJMOnZOYPsSMX7G
	SsmflNOCyEDjTglOLyj3QMnvcvQ1VaZvM4ZP8nebej3vnWCxfhdQI56XUWXXeciStiTh2MGuiH6
	r8XN8Y20Bu4NDkrfH9oOEMBGcrrmDem88MO/9Jo/5s8cJe0jKcPzoBSMfpw117vMIhw7srd1zY1
	9I9lBjUPLeqk10BOAaClUduK+dJ+u55mzVNRwO4lEZ2wVSiPKJxpDafPyhfPeT+htO25370atK6
	Y14VnCtZxQrigDe3hBdoY+kaRXU/b3gKde6E2i96Be0I5k7IXHoNvsRWwqAA17uALmXFFtmCSln
	eAsHP+oWE88Kf9RSzmSabmAa660KXwTeH4empNR4Jx63yc3FIwhmfzmcKxT0ef8qBsqe6UieG6O
	frhwo7ShEq8cVoZ99sDSOaVYxjwoBfiDXat4YqLt5/jXqUWSiTfNxJicSZnf0vF7Sihu2/CBJ8D
	9QahKVIJHsgulzETbtMYVypuJPACWtQWpmYH/qgH+I61aW7m92/078n18pSL1ffhcQa2WY0hNcY
	OEhQnihggDtkNg2DZuuFd3oDh1DykbbOuzHOP6hdFpyd+C6eDK7O
X-Received: by 2002:a17:90b:528a:b0:3b5:a3:4439 with SMTP id 98e67ed59e1d1-3b5e0604fd2mr1879034a91.26.1796394214872;
        Fri, 04 Dec 2026 06:23:34 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeb6e33sm1698969a91.3.2026.12.04.06.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:34 -0800 (PST)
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
Subject: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature sensor
Date: Fri,  4 Dec 2026 22:23:10 +0800
Message-ID: <20261204142313.137015-2-duge1256@gmail.com>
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

Describe the K3 on-die temperature sensor controller, its seven sensor
channels, two clocks, reset and NVMEM voltage reference calibration cells.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
 .../bindings/thermal/spacemit,k3-tsensor.yaml | 82 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 87 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml

diff --git a/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
new file mode 100644
index 000000000000..9eb72512bdd6
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
@@ -0,0 +1,82 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/spacemit,k3-tsensor.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 Thermal Sensor
+
+maintainers:
+  - Jiayu Du <duge1256@gmail.com>
+
+$ref: thermal-sensor.yaml#
+
+properties:
+  compatible:
+    const: spacemit,k3-tsensor
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Core clock
+      - description: Bus clock
+
+  clock-names:
+    items:
+      - const: core
+      - const: bus
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  nvmem-cells:
+    items:
+      - description: Primary voltage reference calibration
+      - description: Backup voltage reference calibration
+
+  nvmem-cell-names:
+    items:
+      - const: soc_rtemp_trim
+      - const: soc_rtemp_trim1
+
+  "#thermal-sensor-cells":
+    const: 1
+    description:
+      Sensor ID, 0 for SoC, 2 for VPU, 3 for GPU and 4-7 for CPU clusters.
+      ID 1 is unused.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - resets
+  - nvmem-cells
+  - nvmem-cell-names
+  - "#thermal-sensor-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k3-clocks.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+
+    thermal@d4018000 {
+        compatible = "spacemit,k3-tsensor";
+        reg = <0xd4018000 0x100>;
+        clocks = <&syscon_apbc CLK_APBC_TSEN>,
+                 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+        clock-names = "core", "bus";
+        interrupts = <61>;
+        resets = <&syscon_apbc RESET_APBC_TSEN>;
+        nvmem-cells = <&soc_rtemp_trim>, <&soc_rtemp_trim1>;
+        nvmem-cell-names = "soc_rtemp_trim", "soc_rtemp_trim1";
+        #thermal-sensor-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index e0af83ecee37..b852a90873a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26531,6 +26531,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
 F:	drivers/nvmem/spacemit-k3-efuse.c
 
+SPACEMIT K3 THERMAL DRIVER
+M:	Jiayu Du <duge1256@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
+
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
 L:	linux-riscv@lists.infradead.org
-- 
2.43.0

