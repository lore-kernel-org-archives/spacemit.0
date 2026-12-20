Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774238;
	b=Fw2eT08gkcmhjhJ6hOe3EezoDiZKFKp1g84Jv4y0EGJgHGdcIPDH50lDWAN6mfD5a3QG
	 bA7oPiIKP3qmymCTnZXkEbJqE2U8gjBOSOTpsMw1LsJeplveuaY8usGpK1KYwnmgIgwlv
	 /2gypDTbBXE7oJDj6lHp/3oqAjXHk79Do2CdMIWg1mN6Iof2i+cITP+SBx3Eh74pNid6+
	 gEoGMOX3LAhTXda/RXQ5xKz+8asDv0sfV1RNrE+zOJHbvGS3ReM0/Yl/6Gzu+tZ+QzFDm
	 kyfNEOOwzSruiKRK1RUiVoYJxNs9H28goT1OYxr5B06hB68o6gLp/b/bU6ytGkJFQRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jJUHabqsSHrsIGtkYQexfZgHOomNslkGffbRQtTDFA=;
	b=v2Og0jauVhNsbuMLP/qiJRizER3UQ8nptLGqKpBQrU5auDyqUsDVsy1RN6Qu+5qBovuO
	 hEhr6/Q9slVGnWQCK8OzaJ6L+VtuMat9Fqq4NewvCFrRwh0heRw8l7SgSq5QPZiVxriUR
	 bQkAbgMKmYiEUKdYBsZ6mlMwh7HDlFw6JCWNk6dBPSxN6+SYoKlB+ZMUUgft5lAZ+6K6+
	 CBgdBOY1QVBHRMK1nkdUfafkR7ZJz/caVQOfHFc9b7us6z5CXwk85stUMIBdLxcdKAJ6L
	 SKhgw5T85HLlAIyd87xN3FynNGebjWVqR2IHHM9XJAhxrsSDO3+H2RsoJjoFKQn8PYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LFHi3lG5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ss8xBI2H;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71809606A332
	for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 13:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71809606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LFHi3lG5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ss8xBI2H
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9p5bN760174
	for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 13:43:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1jJUHabqsSHrsIGtkYQexfZgHOomNslkGffbRQtTDFA=; b=LFHi3lG5BBdi1jK1
	DUGXCmMZgg9lQpqwSLpaD2+rbIqB5tTILWInFitKMfiRGmxTJqf1adYdQ0ze/Zlx
	Mm1enmg8qyzwvkXcfoE2o5Ssoig5UoMB5PI+q3Y4rwRfBkLqHtZ4W1waKsOJ1+6p
	QTAD/K4M3BFGjZnK7kD9XtbWy1/UbnOyg1v6gKbzuA8S/umMsPhQhyAznVSSeWUc
	iD/TBQqqwz9Uu03ovZmgVhrEw2pnVNUZXx045Xjhcyv9xsGWwmqxJQB8rDy2M+sf
	K3lwAAwbQF0vNVE5Dwz2a5OM3VDvuZOpMSs3aomTKLlUO2wnnwZkpX5VnR14JW4w
	CuRZ8A==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgyk6w4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 13:43:57 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b8fce8216cso2620447b3.3
        for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 05:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797774237; x=1798379037; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jJUHabqsSHrsIGtkYQexfZgHOomNslkGffbRQtTDFA=;
        b=Ss8xBI2HtbzAGjul1muzt/Fis9g3VkMHQgIbqvfIlhwM7pAqSQSfEl+tcUVcPnnlrK
         bLRy4yfu0TSnNyJjgAZrlbf3dUtH6Cv30+HK1M2gmnOGQzW3oIEI/wamhKrrrLLEuNCy
         P5Lk6AI2l6FH3tSKmVAkF+QyKSuQKhtLj4zV2lKQQGbaAoQHCSOTuwZ2HTNCmfXYBWPf
         wj/twunRFLVWKs09WpAsSD+NKbQ9ppAFm2Of6ng7lYTxFeqIP8pR4NLhngoFwUILKrLL
         D7XisdaSPv8cyAA30uXfuKAnbTgAQQYURjrDgyCKVibmqhhUZwOOE8O6u7azjuNELIKk
         htdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774237; x=1798379037;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1jJUHabqsSHrsIGtkYQexfZgHOomNslkGffbRQtTDFA=;
        b=KMwSI8Zq0iFp+ZbAHtD9/G/9sKWYCbRBz4fWGO/taM+6EyIdCV/xZM2FrY4iijoAVY
         1Y6ipAz+WkxD8h5XXORPExpMv57qVPqJ3qtCDQrp/CQE9QXJmyy72DWpecu6GSuMPlh7
         uiAnUuw4UVOKMxrnYKwf1AzTGVA6D73pE5gBye3TEYypLEu6EGC5u+NVaU3NMrdjxllP
         ESN1vS2rTIl6322Sn571Z1XXkVIeKuHRetUnYAndsgi+/YLuYVoG5g0CsHC9h9QYqwC5
         Ao3KNTAs9eCOWQ6V0AEehscWjQLtxypI/NpHsuV5QY4aS5EWvx1Jr0XYeRVH1H5lh0Wh
         9jVg==
X-Forwarded-Encrypted: i=1; AL+hErEV9+PEXA0QgJuGg/jLEETRutZ+elM0Q9kSFskuv4Aj5stRAxWjwWA2SVYxckTnOJeQjD9zNzTmiA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEtNGsVLX4SNTTkrzsPPRZ6xh9HQjZn702k/iWU6bO+grkIg9Wr
	D+V10uBoOJjDPSbebVBmBHMS08UP+Mv2+vPdl0+8Q9ReMSS9G0RKALMZXdpy+9wrFhHws9JFqR/
	NfA7BRRWQEL+g+SH4yFj8f/JFViXbQB7u2F5itQBev9Zah0Qk/2g62GZo9BBz+5UnPamCzlQU4S
	U=
X-Gm-Gg: AZFdTZeM/1M0b3vDu9YW9scR68AnYzStiyf8fUgkWseQovvCw9EX0c+6hCFPJUSDSTH
	SXuatAS4AJyZ8KLkGUzfEVTLgDUpeYM1PrBixOKJTmD4Jnyjh5dSChczIgn7Vlo0L0nW/aViIap
	k2j1SmTozvn+TWXnrcs+x95Qh4Gs75VNNQVggl9rWYqbhYCoXoPwU+xF3jaSA3qp0GiNVjnR/6V
	ffgYGYbOaFaGkU3Tt5oEQRE2k67riVXvki1xuZ0INKZyvdKglgJPEeKbgFixRphoLHeBQu8p2NP
	fxVXvSRdtP5Gwn6EKmfeJQZcYwlm7TjqSohLm2PjebWqdDviynGI9oO44tptMmPuFy/ZQJ79ob4
	JbE/WuXK0bJMFSBtaZmI+oJxlEK/iobU+DwlwuHCDokiLMOPi+dxfQekPR0Z8RITy8ffjMIp2w2
	ExGScCGho2j3BCg6r0s8j6
X-Received: by 2002:a05:690c:e1d2:20b0:873:5c0f:27c with SMTP id 00721157ae682-8b8e4e05547mr10227737b3.38.1797774236611;
        Sun, 20 Dec 2026 05:43:56 -0800 (PST)
X-Received: by 2002:a05:690c:e1d2:20b0:873:5c0f:27c with SMTP id 00721157ae682-8b8e4e05547mr10227487b3.38.1797774235645;
        Sun, 20 Dec 2026 05:43:55 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eea7dddbsm13940847b3.22.2026.12.20.05.43.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:43:55 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 08:42:07 -0500
Subject: [PATCH 1/2] irqchip/aclint-sswi: Make the old Kconfig name a
 transitional symbol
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
Message-Id: <20261220-riscv-aclint-sswi-v1-1-74488c884a39@oss.qualcomm.com>
References: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
In-Reply-To: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
To: Thomas Gleixner <tglx@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>,
        Inochi Amaoto <inochiama@gmail.com>, Conor Dooley <conor@kernel.org>,
        Junhui Liu <junhui.liu@pigmoral.tech>,
        Anup Patel <anup@brainfault.org>
Cc: Radu Rendec <radu@rendec.net>, Yixun Lan <dlan@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Guo Ren <guoren@kernel.org>,
        Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
        Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org,
        linux-riscv@lists.infradead.org, sophgo@lists.linux.dev,
        spacemit@lists.linux.dev, Guodong Xu <guodong.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=1801;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=JN94Y46H0yOOF4YVcEwryLLBXsXAWsF0+Q9Vpm18MHs=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz12z3C7Y/n13XNmfOp28/0vNT3i9GsxwWFw4NfCXcuz
 N0kkmfUUcrCIMbFICumyHL4aEv21lc+0b7POX/AzGFlAhnCwMUpABOZsJThnwHzGvaADz5OHpcu
 brT6/726SD+bmT3/ULBc+Zem3zU/lBkZJheLb6phvxHR9nv+dn7ZiycPrO6ZdE6qrfdELSPTHAl
 zFgA=
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX5xv1wjCrpENs
 FLJuiU5CsMZb5hIJNHfjf3wgP25DOb4eNRGqhPZeHyUocu7vOp0ilCI5QxgmMw8LY6flvk675O3
 f8PeaBz74b17m9VE+XvJXdXxd4Sghs4=
X-Proofpoint-GUID: zv3ofrBQkM6phJVUzdc0rfvZgG9wOYI1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX86d9TuamlvB/
 UhkCq+NrOmVi9IsHekhxsGF9zKC1qQ04fl/26lwMaBZYl4QRHt1A7ypLo2ZeE8ctZMKjXLyddol
 Ul+5nEvajDS6Z4StSOQK4tm67WBNU7AZgfarmidhvTQdNgOKsq4Zn4DIllucZJySZFePQcfEHXL
 lTuWcFn8oMZpIZqDThG01kwMuG+STg1eWv9TS+qJZhhkLTfeTKgggD56oJF/xlybdj2eR9LXM48
 geFsTwnJj0BCvyY7oANhd2Qe+9EzMXQs/H2Wv27w4L2yTXGkQIVXpwFAmDWfAIKtMWj0mcrhA+g
 qLlWKCJA5ek/hQMGYImylWXhqMCLqK5N7iIjTyfyflSQLz+ccXwMuzWjfSV1Fo9ER/oTxEyriPO
 o1tDZYO1oT+supHxttzhQcjBPJTJJXrcAAaO8blmTUKeowljte+jALAbBDFFL2dXQFJP0W4yhbq
 TnBFyAnhg5tLvv1PsBA==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b27db9d cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=gNcLsWtmOGy9LzOdkx4A:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-ORIG-GUID: zv3ofrBQkM6phJVUzdc0rfvZgG9wOYI1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200040

Commit df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize
aclint-sswi driver and add MIPS P800 support") renamed
THEAD_C900_ACLINT_SSWI to ACLINT_SSWI and kept the old name as a symbol
that selects the new one. The old symbol has no prompt, so Kconfig
discards its value from a config file, and a configuration with
CONFIG_THEAD_C900_ACLINT_SSWI=y ends up with ACLINT_SSWI disabled.

Mark the old symbol as transitional, so that its value becomes the
default of ACLINT_SSWI.

Fixes: df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize aclint-sswi driver and add MIPS P800 support")
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
PS: the 'transitional' attribute did not exist when the option was
renamed in v6.17. It was added in v6.18, by
commit f9afce4f32e9 ("kconfig: Add transitional symbol attribute for
migration support").
---
 drivers/irqchip/Kconfig | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 136bab41f8011..6620cb7586362 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -681,6 +681,7 @@ config STARFIVE_JHB100_INTC
 
 config ACLINT_SSWI
 	bool "RISC-V ACLINT S-mode IPI Interrupt Controller"
+	default THEAD_C900_ACLINT_SSWI
 	depends on RISCV
 	depends on SMP
 	select IRQ_DOMAIN_HIERARCHY
@@ -693,10 +694,12 @@ config ACLINT_SSWI
 
 	  If you don't know what to do here, say Y.
 
-# Backwards compatibility so oldconfig does not drop it.
 config THEAD_C900_ACLINT_SSWI
 	bool
-	select ACLINT_SSWI
+	transitional
+	help
+	  Transitional config for THEAD_C900_ACLINT_SSWI to ACLINT_SSWI
+	  migration.
 
 config EXYNOS_IRQ_COMBINER
 	bool "Samsung Exynos IRQ combiner support" if COMPILE_TEST

-- 
2.43.0

