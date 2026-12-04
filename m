Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364157;
	b=gFR7LQBGphjrGK+iB1h+b8/exVclMmYwe23tkcn3RRvoJPtYZHC6HdeCTYxNDM8orpc4
	 aCZq1u1gVWEuPkLJgc6IlaDmpr6LLBwyfuM0+TmVIfkVKj89THP0Zcjb0gXPJKIkI/Amy
	 uOrw8zThHROl7qV6iSeyO2/7AArO/kUHu7dEHFfeiEnoKIsZ8yQrhWrKArTKF+Ohsg0QJ
	 4gfMfHvhQJn1UHdtuA9gEPcxXX9CFNdIDm7quJMTbJM9BOIEfaw7SWzFFzIN/rTLye9dV
	 OXLYIWBUOUiBXbfH9869bzri4BCO1K9jRVW7Qw9thsmi1NS46H3wreChz2CKusKWeYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364157;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=oIApzGuQ+Yv82wOB4uI8YaQOA+qTCrdwCi6LMP+ZId8=;
	b=CcxCtuHtkQYbx9BihortQMCXwDd1+hfpxJJ0w9LUUtS/3VW9sgoXpTWJ01JIxpcOh1qX
	 8KUyOF/Ch8p0tGo4Ep59E4qEclxtXFaPE+QCQ02zYoyivnJGbM48k6xwpcV5rh68pJtcr
	 XBU/qVAjqqRubL/a5o+HhXFpjvdVgxT6Z0e3rt+tU4JS0obyfiSELBhLzWM6vB263Zd+a
	 Cgy5G3FySA7euUpSDw2onEdqnFWDYIq28PWBE0pl3MuvaYX+fCLlcWIgI12m+qpeWK8wJ
	 Qzoh3bYtsdqyQK6aIXKllEo1XNSeQPlqaEc7xCBKMrF4wauikPJNl1ZZYEfp3QPGSbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=ieCzfFGZ;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3606B606A33B
	for <spacemit@lists.linux.dev>; Fri,  4 Dec 2026 06:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3606B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=ieCzfFGZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796364103;
	bh=oIApzGuQ+Yv82wOB4uI8YaQOA+qTCrdwCi6LMP+ZId8=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=ieCzfFGZbo6T1st3KbL1Of1ztdIEH+4bfrFEAjhTNncSKnlnIdpgU3cx5eWyq/YjO
	 mPEl9NiJDXAlv1Si4qm3N4FLnEH8gDpioOhuafRjHAlyT7h5OIY8chaE/qV0sH50x6
	 qoP8S83AIOEHKKvvKNYk4cs/pCw29CLIk1ThCcao=
X-QQ-mid: esmtpgz15t1796364102t3b98aab8
X-QQ-Originating-IP: 2N9jc/XZbYjMyqCRkMLgxEgbpqT6ZYGGVpL6BOr/bP4=
Received: from = ( [183.48.244.222])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 14:01:38 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10077798601688367238
EX-QQ-RecipientCnt: 18
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Fri, 04 Dec 2026 06:01:31 +0000
Subject: [PATCH v5 1/5] dt-bindings: timer: Add SpacemiT K1 timer
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-spacemit-soc-timer-v5-1-c863b6ffc645@linux.spacemit.com>
References: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
In-Reply-To: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2646;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=pobP7exYWnTaBrnQZQ4LzJSm5kx+ykJf1qMLPfyky+4=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNlC4TaBt4Ti/tdbf91+UfLBjn9yeT9FfwYfqf66+rhi5
 N3E7SaJHaUsDGJcDLJiiizdD3i2FfhE2RYIFPrCzGFlAhnCwMUpABPR3MnIsISDUenqt0VMGz79
 6rjP56wQtfq90KUdUiJnNqbl/vm9Opfhf9DWsjO8cckPDzh2dGebti7Irjok0dOsZtbLXh1Z1Wj
 DAgA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: N0yntFC9EIUMziUlJ7Je1wfdiSUz59WWlSzWKgF8lO1mnUKvrf0ywdqi
	SESDavxaZpqElAUCy8nxRy8aGUznE6iUuzxykBde29oaYOJV0aWBZAHayOnWFivypgu8UPR
	V48rR0Q3VHoQ1ZK/kZCH1YhplPo8mpAMeDXcYu2tzHNj2nLDJtRme2VQ73PBEAmroMBu9ev
	CSlkBh3kTLfwCSpALMKg0R0Z4SPYoD7jmT7G+lTu6SEgQQmqAm133ecH9nuS2RVbtV9X+bY
	oeyJEncIE5bjy8QldGV5wbgqG0k25tuEdXFvfPeJqOTuI/w/KuXJp7Qj8s5LKumMUwWD2wD
	VnF1nbEVnZ+1AF5bNPAmtomQMEDnRnxMiRHm6oeZIfvP6AEneHHMNK9w3s07j6/Jw9yHFKa
	HKWnKiSFL1esG0cCGtUIWuX8WI8/pQa8pXQjNV3Kga5XcJIkTTHdeqw6tiMlcnPnQGXKLwx
	vNNatkwDGfRjRroL96xp4ub2VR2NlveZjGH0qDmXR5ZpONiwglhLPyyf5/FtHoge5cGpa/o
	/ovyBsgW8Kr0jPZdItD6A5fzD4kOnlE3p9EtVk8ojwO21JSx/9AUp+QB3zje4LYz9214XCT
	7Tsm/vqoQd99sye3CI+vmZ7GSEbrDQtDan+XtOTnTtaHsYavsxXgXrTumFH7X0Le+ht7LIl
	1ibJy26mG130r58zrKSi+x4Per0OiIIfkohCCnf/dzw95Keek2q4APlW4E0/62vu3w8BQRM
	pXN0dKFkmMVl2CMPQAIlCxvMuTsspec8WbFFjPA3ERSrmtehLN2Pub+Vb9kFiY3y4kGyc7c
	0fobJab3RAsV1lkpCHDzd4DSrnGQ4bzhtsKVwnbddtwxHNVIbLPGrzCa8w5zJsMC6P0ijh5
	TC6Y9RCDnB3GBDCGo0Yc2XXGG3mLZeztk9z5xZHH0GcSgvXkCE/B+GQWnc7sLkjOWO73OeY
	T0BEa+m6l+AtGfap89JGxT36awcagsTUfpH58VWgvFouvrz83j2ErYAfV6BN8RsCcMVkNcw
	m34IQEU8vW8TDpI0uAJYF0VHY9J3vRYg3aD66M992R/FW8RyEuy7pU0XeSg+zlw8BbaESwN
	VDPwr4G1F2UopWKqfB3rDhtw6UZ66oi8aNFEMZS1sRFhmuWcTo0+0XEFrr7eq4oHlr3N7oq
	8RgJGhfzBud5P5cXg29m/Z2C9g==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

The SpacemiT timer block provides three 32-bit counters, each with three
match comparators and an interrupt output. Describe its register range,
interrupts, functional and bus clocks, and reset.

K3 uses the same register interface, so describe its timer with a
SoC-specific compatible followed by the K1 fallback.

Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 .../bindings/timer/spacemit,k1-timer.yaml          | 71 ++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml b/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
new file mode 100644
index 000000000000..769cb78a8487
--- /dev/null
+++ b/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/timer/spacemit,k1-timer.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K1 timer
+
+maintainers:
+  - Troy Mitchell <troy.mitchell@linux.spacemit.com>
+
+description:
+  The timer block contains three 32-bit up counters, each with three match
+  comparators and an interrupt output. Each counter can use the functional
+  clock or the internal 32.768 kHz clock and supports free-running and
+  periodic operation.
+
+properties:
+  compatible:
+    oneOf:
+      - const: spacemit,k1-timer
+      - items:
+          - const: spacemit,k3-timer
+          - const: spacemit,k1-timer
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Functional clock
+      - description: APB bus clock
+
+  clock-names:
+    items:
+      - const: func
+      - const: bus
+
+  interrupts:
+    minItems: 1
+    items:
+      - description: Counter 0 interrupt
+      - description: Counter 1 interrupt
+      - description: Counter 2 interrupt
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - resets
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k1-syscon.h>
+
+    timer@d4014000 {
+        compatible = "spacemit,k1-timer";
+        reg = <0xd4014000 0x100>;
+        clocks = <&syscon_apbc CLK_TIMERS1>,
+                 <&syscon_apbc CLK_TIMERS1_BUS>;
+        clock-names = "func", "bus";
+        interrupts = <23>;
+        resets = <&syscon_apbc RESET_TIMERS1>;
+    };

-- 
2.56.0

