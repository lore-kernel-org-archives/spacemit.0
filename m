Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104969;
	b=TIR75/niKSmXVFZRLv9JzdPaIWNKmIQyVqr3eVIFMjEIUhryHm/vXCVidap6MrKt0plc
	 pBOOHxp2rDNCC6J905hn7w44GL472kxRH8InhlDyTpKaurUDyRzpN2ILWF+76+tDSd8+X
	 ljUFSWxCl7Spa7S1bSq7X5ifj91zixOICOmCjz9AiTVg9AifiB4rBMkOLfEsU4iTgnOtH
	 hewF9lrGFx1trEDsl9H2BQq4OHFsmAIO15eue9zyjvJzK8B5DCgWtMHzCf+IFy26oZRNl
	 MHjFatzv1jVuYrvKCEvQMxtH62UqU+bGrPb6UTGO/t4Nkejez86NRLK9OP9kgd3+vWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104969;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=9C52lpLiBLTqVNoMP6Pk+VG3W7y3HBDs9tcYTD0Fhy4=;
	b=S1u63VzeAEeRx/aCBWVFtpIuXQe3PV2Z/KF3EJ1Ca50hEQ8scKJD5XfpE67snvj1U0NO
	 8REHFho/MqUxmzma6crbM4Fm3xupFqLvQPFrj9JWTEoW9sF2sg34ucV84/Eg9WIERZ46d
	 mFcBZY20j+0BOT/1ByR4YUlOqJ94wYYMj4EVbVUJPu0j5VL8F+hNf1XrMAOXoFSKtJ554
	 PR2MxFvEbweQFol+SAvZvaDaYXqMBd7spquBkoNJsctH1Io3/sM9NZopJpPeW2B39mHMG
	 ZMQTdNn33aP3I6zQy3q0j0Nrg6cKcAWT6R5Jua82uNjRdtcohyNioEMT8KzxGXYdUfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=SHeqtlts;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEF8606A33A
	for <spacemit@lists.linux.dev>; Tue,  1 Dec 2026 06:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADEF8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=SHeqtlts
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796104924;
	bh=9C52lpLiBLTqVNoMP6Pk+VG3W7y3HBDs9tcYTD0Fhy4=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=SHeqtlts+sCfAtqDkT0sYPMkGhstVj86eF8MDLfKj/XL8fXwl/X7tuVB//NQ36qvN
	 XYvrkS4invIQO5b/nteiwtaoB42QyUIypa3psuxkV8CY8pq1NViZh3O4vr8cAWGfwU
	 4ZkDeiecHQhvcfrOStRheKOE4bOPiGys9Zxywykc=
X-QQ-mid: zesmtpgz7t1796104917te71f9376
X-QQ-Originating-IP: 3hmhweGFTh+Dm2dv231nzPhOg79h2FUj/158hvPqhlc=
Received: from = ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 14:01:53 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10261913326406226087
EX-QQ-RecipientCnt: 19
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Tue, 01 Dec 2026 06:01:34 +0000
Subject: [PATCH v4 1/5] dt-bindings: timer: Add SpacemiT K1 timer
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-spacemit-soc-timer-v4-1-738bd5a1f8ec@linux.spacemit.com>
References: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
In-Reply-To: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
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
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2756;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=TWUUxEaz342Ge9sbZBACWBfcGLPnf8wNgtYdi+ZPS+8=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNl8ScfP9Bs39hry/mQzPrTtg6iguoNDh3BfonbSm9ePi
 1kXp3J2lLIwiHExyIopsnQ/4NlW4BNlWyBQ6Aszh5UJZAgDF6cATOTieob/gauVY5guTJyc3KXE
 c1tsqTyr0MkVLzzZze1mRGbeTOkJYWSYreHz465lySc2sbXt7Ev4jjBu4M/eJWDw85PLSpuuQ6F
 sAA==
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OJjygrmAaYksJhAVsKdOF8MT67G3toNRIyKERrEm9nO/vlNHsQdjsWTP
	oxs1j0+0DkV0HIAk0km0AAml2Alebkf/2JffBC78jWjqc5PQmAVagMWBPqKDc2mHgqHN8o/
	IibDgfNmIDnj9s3lbMZbQuJbVAsmA1E0c42bq9FIn8CpT8yhoR9wM1rHZ3Hft9PFi/IHjhT
	DIUaUI8G0a7FuJ4lnWW19XCsoBPpjNwy62Q0oPmAvsf7uZ8rBWQ/jPeTRhumjEET5jcIFo0
	1M+tX0+WHmTCWw17SadUfVw6JqYZyjj3D5p6SkCHKoo7vTWgGvXkFCMI00DVuGUsrFL9m9C
	KaLlFycJDPffM8rNhER4wXsc63dmMksjdMXFdPfFuV/+bctH2FvcEN0gnmGpi2K9Ag4Iv4M
	sscAtzJO+EWw1bwcY3+yOYAHSQIIdA3B/OqzCrfdAh5QofEWp7Q1aA3h5cDZYB4G0/tSlJz
	LtgqaBCpMzeK5i3t6khTKCudEoKNmkPEsQdIOjBioqbdfdmxMWgwDjH110p5xn2AiJa0siX
	DFRQec4hQmoCjCfldAPtGGUEO0AKcCP8K0KGnVuPkXNsWswcoix4bhGI4/ZgG6CrHeP5k1t
	Cpa6PcPUJbZX8LOiYaWdaYp0Ta8iZKaAClqeK/7oYPuvv1AVyNoWyrYHQ1fQ1ZJWxp4D80G
	ZuYy5YNcD96pfUsm/846iNJMUy990a83L3YlMl1m3NNO1UNRjfE+S2oVZ+kTO3xclHq6ZtK
	+Ve0YuHfDqEszKXW/JmyRyT5c08AKnubrenyPAvSE55aw9qlk+059hFyQxYA1SRf95L2nSm
	w87YSMUf2rO2aYfI6+O5hpaKuXkCEnLvDNdW213BdpD3jyeK/oGcJJLYXfIvBCbt57gnGFz
	qwTQcFrl3clrjNN6GNgfktnIlled8j1n8MAOCoA7fA4EYoV/FwNrSOzTd6WdOxCwvpjSK5+
	jfrG2Kl028FUAjoZhnvMvxQ2m1FwPfINMmKyIYJcvKY0rSUZy7H82CvyNVlSV1JyObXi45m
	xm1aES8qgLcIVF9avrynubD4bIgW1N/Im5vO6CT0X7q/3/u6SWTGSfsWr6t7hwHqsMnzHwQ
	dD+tHcCdgNJ8sGc1FEI+psBuqgaBH2iU+f03EafnqTzd1ldzqCdc8c=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

The SpacemiT timer block provides three 32-bit counters, each with three
match comparators and an interrupt output. Describe its register range,
interrupts, functional and bus clocks, and reset.

K3 uses the same register interface, so describe its timer with a
SoC-specific compatible followed by the K1 fallback.

Tested-by: Frédéric Mahé <frederic.mahe@cirad.fr> # BPI-F3
Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Tested-by: Anand Moon <linux.amoon@gmail.com>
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

