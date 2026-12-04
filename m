Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358104;
	b=lqV0v/wAcqc6dUkwvu2GD7LoEc8jKdtiB+gcVrt36eWaY8K/g+N+ckPA4WWpOzjeKwMc
	 o1d0kyqCxnVgoOol24vX7YgyXXUqS3t0oYuGDqv4hpm8ZDzfuuR6LZzIdDJ7XT5JBnz87
	 LvhT9BlDMDVZlRqTemK+0L56apvv/E4yDcnfcHdYr1P5IL33tToa2OBdgkS6O59ifgnE0
	 eL4gUw6BBHE1DdBQGzNTIOK/s6M2eaUtigYytoEiGnsI4WrO/FxDM5DfF+9lNXjfDi+nE
	 4YojiX41oLoZwH/QaRH3y2Hugaxqz5EVhaakzpuiDqLbRzNaN0LtX0mS9hW63QsWCGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358104;
	h=DMARC-Filter:DKIM-Signature:Subject:Message-Id:X-Lms-Return-Path:
	 Content-Type:Cc:X-Mailer:In-Reply-To:References:To:From:Mime-Version:
	 Received:Content-Transfer-Encoding:Date:X-Original-From;
	bh=cKWwXc1sHnaEbx+n8Tn4iY6L/+lFbI523z20bvEOPno=;
	b=wrc/p+11XofqVftuGY22m3s0yE270nxJVnVsGVymWb/MFxEbHnQilrydrEXJnF0tAne7
	 CuG3C9Ytw2p2st+Zaxm5GnxDVugyqieBz3AtWeC9rOy/LuWITZEuQv1+0GblhAR4v6qSo
	 CvAuyEMkIOt6bcZJfiQd+/rsimRRt2pRWTIogKnrhFPnj0bKPmaWUA8aGGGKdI+J1ncv4
	 aOHLIu+yPOKGYGejc9D6WD7bKuXZjkho+/PQoseUImBedqaGLtDgZf+BuhBwSNuow50ds
	 3nZz5jdmD+7JiDO/8bMqPwGNIy5kO7P0SNyRYzTmtbUmVBGDF34TX9dK/ZBg2w7VEBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=MnEVkJgZ;
	arc=none smtp.remote-ip=209.127.231.39
Received: from va-2-39.ptr.blmpb.com (va-2-39.ptr.blmpb.com [209.127.231.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB29606A69C
	for <spacemit@lists.linux.dev>; Fri,  4 Dec 2026 04:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB29606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=MnEVkJgZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358099;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=cKWwXc1sHnaEbx+n8Tn4iY6L/+lFbI523z20bvEOPno=;
 b=MnEVkJgZetZrQHZa9LqpfGvBJQ8r7eTm77dQSUM9zVu8ANbOd88c/klx3tZMrx7Rl8N0Ba
 ZLxMwoZDz5lvv4MEF+1CH3eAVVpEGoUEmAvB7MZE5x22i/+dwv5wT8LPO4EO7+xN98INLK
 bYx53O+tBbeREMEwAuN376Z+tmqyhXxcCGCeyEUedTXy0Tf/i8bdDt8aX2JWSI7k3aG6ZZ
 mYQXo9JnU3MFXttMQSepxPKYj9qwWKXdqY0GpidZkqct23dBcySD3nKP0Ibzn2zqbNzMa1
 BVpQg7QCAJOvczAyqOROINhRbMLdqhrViR5sN9NE7qzrTQwe45b/mSZ6iEIbnQ==
Subject: [PATCH v2 10/13] riscv: dts: spacemit: Add K3 eSPI pin group
Message-Id: <20261204042112.2985112-11-yang.wang@deepcomputing.io>
X-Lms-Return-Path: <lba+26b123fd1+bb28d5+lists.linux.dev+yang.wang@deepcomputing.io>
Content-Type: text/plain; charset=UTF-8
Cc: "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Yixun Lan" <dlan@kernel.org>, 
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>, 
	"Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	<devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
To: <linux-kernel@vger.kernel.org>
From: "Wang Yang" <yang.wang@deepcomputing.io>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Received: from ubuntu.. ([183.23.101.24]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:21:36 +0800
Content-Transfer-Encoding: 7bit
Date: Fri,  4 Dec 2026 12:21:08 +0800
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>

Use normal pull-up explicitly and describe 25 mA drive as DS10 at 1.8 V.

Prepared with OpenAI Codex assistance.

Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
---
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 24 ++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
index cb4f4f4e33af..90f2de7a5c07 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
@@ -11,6 +11,30 @@
 #define K3_GPIO(x)	(x / 32) (x % 32)
 
 &pinctrl {
+	espi0_2_cfg: espi0-2-cfg {
+		espi0-0-pins {
+			pinmux = <K3_PADCONF(91, 4)>,	/* espi0 d0 */
+				 <K3_PADCONF(92, 4)>,	/* espi0 d1 */
+				 <K3_PADCONF(93, 4)>,	/* espi0 d2 */
+				 <K3_PADCONF(94, 4)>,	/* espi0 d3 */
+				 <K3_PADCONF(95, 4)>,	/* espi0 cs */
+				 <K3_PADCONF(97, 4)>,	/* espi0 reset */
+				 <K3_PADCONF(98, 4)>;	/* espi0 alert */
+
+			bias-pull-up = <0>;		/* normal pull-up */
+			drive-strength = <25>;		/* DS10 at 1.8V */
+			power-source = <1800>;
+		};
+
+		espi0-1-pins {
+			pinmux = <K3_PADCONF(96, 4)>;	/* espi0 clk */
+
+			bias-pull-down;			/* normal pull-down */
+			drive-strength = <25>;		/* DS10 at 1.8V */
+			power-source = <1800>;
+		};
+	};
+
 	gmac0_rgmii_0_cfg: gmac0-rgmii-0-cfg {
 		gmac0-rgmii-0-pins {
 			pinmux = <K3_PADCONF(0, 1)>,	/* gmac0_rxdv */
-- 
2.43.0
