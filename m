Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469703;
	b=I42d+lD2aM5rLOaamXk7sI3XpW2ADN/Eij57FEeB6mnF5JQZm0K13OiaWZegDOjNLIGq
	 VyrkPKSGN6J7Wj+I852fqZDLF0nCDY/M0qvd5p0ELdKyqG4+sLDgXFL5eFmlUb6IvpwyY
	 ImPAczJYBIJKLJlcPWhIhpzwsImyrKF4OWD4G2ZhX7kR18y9RRwg5G2TlbG74L3GlAXn9
	 GkO7Lnt2/Rc/esSctRJ3i6ph3yUqMHoh7wzHXXrg82qkuj5tGBOvzdHktYotDsfDIhZuM
	 reMTmQ6r9tI4cPm+r6pDSg6PgDy+crkwb1Dt8KdC+ATn6Nq3qjEDAK4KW+xNlx1X0WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TwKWfSrgNcAAY+cFq++LtomArDmr/xer8vj79kjg0Zo=;
	b=Q3TMsbPZbzTI2fmUEcAh/rHRXwSMnEq7ZTllzrM0eQCRJizePx+y3zSPKkUewzG30ZI1
	 nxGyUQb0EHB8BZ8TCKB+B8PwZpL4itaZJQJatVu2KdMn5uJjqSmOdVpsP5QLpYJIWxOT3
	 OXJQV4xx7YAmbCytAnKaR7vy5AwBeS/m5alFsC3w1GSSHaMF2I7COe0uNT6hR7H7RRBX3
	 MVrKchzw7FT5/Z7OrvSC2scaLMRXUfYu2gUpdhbAg/qNFfdmYn5bCo47dGRlpdXCWCzgJ
	 uPdqGX7iiTfaQnOkpnwJoWD5Ar3yro/lF6azP0x0UR9Z8k2HfsPVxdfpHTlrSqSDtYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lYnhz/ey";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387F5606A693
	for <spacemit@lists.linux.dev>; Mon, 28 Dec 2026 14:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 387F5606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYnhz/ey
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso1729081a91.3
        for <spacemit@lists.linux.dev>; Mon, 28 Dec 2026 06:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469702; x=1799074502; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TwKWfSrgNcAAY+cFq++LtomArDmr/xer8vj79kjg0Zo=;
        b=lYnhz/eyGS9w+XATRbwVdYwvK/6ZkCdbGlMW2XUvpOm7xYcn3k15nfXmqmnv6o4mny
         GREJQ/FwbIobyn6ziHTUR7Ob8GBDfJeMqMEDJHCDzJv2guOBuMS7t/HHgvbaA14EERVL
         9nIM5DWSdk7DSyk8RmRoqjNT4GSj+sHLvE5+pZOxegj3kAyy8YvJt3vv7qBRMFM1yobP
         sG9u9NIZnzd0Y8BeqUraC/qxPS331PwVq3TUF1j5iYUYYkUFShbMx3equ3z39EXaJsdB
         hZRAjls101MddeLao8RAvBxJdrIZWAHYBwIFaEaBmPHt3iO44ZV6qOycJYLuosn9pXfy
         4azg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469702; x=1799074502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TwKWfSrgNcAAY+cFq++LtomArDmr/xer8vj79kjg0Zo=;
        b=lL1MMgwpHRG5eQ1L82ncBZJx4mQzbtPPbUXPYswG0r//wOwkJ89XcSM2IWDlDmOslu
         GAaBinNszpSVak+Eka3Llevu/MNMLg6hI1AIWVijuK9RCYvQIVuCYKwg4KlcqUSaFxu/
         MG6j8fiYSDv7YAV7Du0+eNXRn6RqA0TVXd2xqzHbYwDD82FF+HsazILCiUdMyQ/RqWlu
         yKRF9FVSve5mQ6hQSym5Nw8kQtOPzN0N8ndvy50uzZ6f3f4Z5SNH6bsJ8y68nRZLC+O5
         HmXQpwR8SoNpeVHGeDVbHNwVmM6T40ZhB8cjMUOifF6OQNZw5eD5hR8Q4Z8t0cOpYjbB
         o1dg==
X-Forwarded-Encrypted: i=1; AL+hErGmmCyXA++NL9tQlArV6L/6iWkJmwVpGRVFfZelxv0iuTjvpYHREEbqhmUCOaZGrz0NUPkt2l/N/w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFx5Xih/x2dcMi6Qp5eZ91R6dHRgJOemPU4Bnc7Fs9lupGC564M
	o4q5VQvTdkA90fE3tS0l5wGPvK2dcbY/VMil7QJiONUiEnMByP9Zmd90
X-Gm-Gg: AZFdTZeZr+x4ptEVTDysPBvcxIHwyAfEfqVNgBKnr2xuMlZt2h4kJPK1xiYtYzrmU7l
	pv9glve/D0lkUGHCojhJq7Nhb+9j0nLNkmbWm9TvNiZZWn+ynEVrok69lZ/qJ+zd2KbdD8xlOmP
	biQU/nKk0lMNhf2ywJA6i/hi2A9YketMzsSogaEdaZcqPcq7e/QCHf/tF93M77NshikP28WEW2Z
	PpMJhJ9fdq7wmypepbSIvb8kI7zsnXHzUrFVGIKt8qulBrgXQhdM9kkqa0DG1tTYm9IH6MsjBdC
	wv0ejSNwIupAVX2XbuEW31dV5q64yx9p0iQuAPRcRRtGwT7QJfRiEhzcx09TrGqIBWPp0Govnip
	Lp0gRz3zkoMU+CUW09BxHmhPXjTf+UGzYMgQQvEKcoYcBanHSO5V7ufYBU760DCkZEZz0e3g0Qu
	7ilmEDD4SojjzexqJ8gmCpNZ1lRkf2a6LOixoAqG6lccw+WZtHM9kU5vOvNYEdWKcfF3X8Ljv14
	zEtAqiB/O6EctmJpH2D6NJru2WTrYv7ChMGCYwEPG6A6fLbmp7qtHjf4YsVeCx7FWa61IvurzDP
	7EWeELlhnvb/NCebCRquig806Ru2Vo2D2YTh7uJr3gZKvpe01c9Xd+P7FU2abjS2bRdZkxE=
X-Received: by 2002:a17:90b:1dce:b0:3bb:ac72:12de with SMTP id 98e67ed59e1d1-3bbbb458ceamr15435150a91.15.1798469702458;
        Mon, 28 Dec 2026 06:55:02 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:55:02 -0800 (PST)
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
	ipedrosa@redhat.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature sensor
Date: Mon, 28 Dec 2026 22:54:32 +0800
Message-ID: <20261228145434.47765-2-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
References: <20261228145434.47765-1-duge1256@gmail.com>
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
 .../bindings/thermal/spacemit,k3-tsensor.yaml | 83 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 88 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml

diff --git a/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
new file mode 100644
index 000000000000..17eeeb125136
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
@@ -0,0 +1,83 @@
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
+  interrupts:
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
+  - interrupts
+  - clocks
+  - clock-names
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
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+
+    thermal@d4018000 {
+        compatible = "spacemit,k3-tsensor";
+        reg = <0xd4018000 0x100>;
+        interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&syscon_apbc CLK_APBC_TSEN>,
+                 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+        clock-names = "core", "bus";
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

