Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774244;
	b=KQNGvP/m3LlE+wAx/1Ew3a/cklP917SUbcUBl8Wl6agV0vjgDQBl0SJJ6G2nVyeKGgP+
	 tWLdOgTChU82Z7o//AFdfxLJd/QMhmP4q70k3EErI0o3uAQWsW+KlWLnKKto247B2PMkv
	 w1uQX3WKkD35MXS5O6Kde1x5d0GP5n4DlywyqSyHhLejYH90dWXsiP2/TWaj5+8FX7Qml
	 VCahBs1IlDxxxfXtZI4V2jg2pZ8b/0UW9njLsOOCmFhxdRhgOIhSo/yJOVf+Y+MicAF86
	 NvuipdQlw82SMNT7f7w8yEGH7HKwol5kKnsEglKxYZWf1TO1pyjWHU2YeaXs/CIIQ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774244;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wo5QZjET9VT7RmVGB87Cdt8VqV7yPzyQsBS4W6TJKiQ=;
	b=cgTrbzeUS+g/wkf4msrmY0JE6fQSAIpW5hyApYmTfClvFpbFK2PS/KnGjd3lqDee4IpH
	 TUm8+OQCHc3F3zRWRBSm55LDgLqL8Q8ryvXCMSCuPvtTGbLNgIxTvNukveP8SXI6V6X8g
	 RCqn+CbMR5Jzzy+7tag9AGYJtx8yEFHsWo/O7JyxWaFcyUEdx6Kcl7PiN3RXNdKQLm3/l
	 1ENit3nXJ1YjDGIGW67GQjbB8E/6aYyc1mtyavMTy6Lvl5g/sEkdqWSm7hHS3TgcSvH27
	 tH/Lquiqn6Ps1x3Ya17MljlqI9D5/r4BbW8dhIWEKmrjsFeNBcq3UFMIVkP529k7iYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P6SARzV4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dhmjvxke;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECF0606A325
	for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 13:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CECF0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P6SARzV4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dhmjvxke
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9q6UL2786493
	for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 13:44:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wo5QZjET9VT7RmVGB87Cdt8VqV7yPzyQsBS4W6TJKiQ=; b=P6SARzV4+xzcUe/B
	xOna2SNdPDJ9INNA9NKJizXQ5wRUI0uhf9vQh791LHpZKF++yjwCve7jnIk9txmP
	t+jFZRUXFGyBoCyUsiJvZgOsKuv/GAF0uFwnzt5GbNmgO5MJ6xMsjIJ9ypiyiMHT
	RfdWczP+f9KDEky+lwifYQOIsl/epMfe+yWlpxfJHOczYMiVjTJC/0ONBO4yW9ut
	LZJz3UvKC2vrYFtaAT1B4gotigk3VW+/dqhbQWra1wsrOYMuZ9mso+49NKQwFzgB
	a9BIIEWPoCMNatSfR/G2zjOgGqU57H3LjAsLCLQf9qVMVC5kmdi9C+tzlKL46qml
	Uy/Xrw==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8k2th-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 13:44:02 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b8e4531c29so15428737b3.0
        for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 05:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797774242; x=1798379042; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wo5QZjET9VT7RmVGB87Cdt8VqV7yPzyQsBS4W6TJKiQ=;
        b=dhmjvxkeDTBi8lBlWzux08MSvMftl0kEywds8AIcrP8xwSJnFuZeJUex25Vy+MhvDi
         EU3doZ5y3+XRGzIroOrU6tj4BnbQUN1sYj8c6BgCP5qlYJNwGv1klvMKtfp+FgLtH7lU
         f5pnGIfg1eF2ym3Fuw+LhuGYCSZaPK+auq0giaEsi5B92mNeLJANpqSU7EI4apvdBwfp
         +HvuKH4ia9bkETsSdF1xVci8bLVs96shURXuYoZNfvvW3LubcNibXcDt4oRRIOh6N69q
         dfDENdajK2Mv5gPfp7uScy7xBg2nKQZDmsSFoXVCSlhyNsajEivtN6CalNRYF6cSZtcA
         Y4zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774242; x=1798379042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wo5QZjET9VT7RmVGB87Cdt8VqV7yPzyQsBS4W6TJKiQ=;
        b=YjYdEWyHNhwpKFdkUzrWrrrukVWRrl8HiAop+VFB1zS9RQt+1k79qPhBR4BVSWV8je
         rKmwXDwY4WbG86arRvYnMkRzLp4WOXZzsJS8HDk0ZfK3bqXGiY/86umxorrRZkGtUrYa
         hRJ+lnq8xmy2EbX0cCY9IAGv1bcQAkjuUWSIXIamL2l1pYAr+cH3ai7VIGL1BfvoO/k3
         nxwCBhGxMyv/3t7s8UK6vQIOr0XyytzyNKq9s/l2vJQx4au5xjMtIK1mguKjP46L9dyw
         pBLWpi+98l/iXwZWiGKe1MgIyspw0myKq221vGLdkvCeTRy1KSOEdc8GpvwuZdBBrp3u
         cOWQ==
X-Forwarded-Encrypted: i=1; AL+hErHAWnj2681fFmiHsP8/pH8A88mYj9IL4oa09zvYCEHMtLWGzd4fkkHXIAMouJTqDFt6OkBeypXkqQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEKWL7/YajaxeEEKWojYr21oEm+kA9pC6esN81J0A/B2wgihhjL
	Xl5Qr4yD/KfnP0hKCfP8QoZ0dsQbnfMZP7st//USABXn4kAEZVJXJJou/cwZZNvhCiySfIAJ1A7
	UOkcuh5Wqn5Od/3+91uenb9hiP04nRNJfc0S2ZUTvbWp0sd1hLTiJf0OhR1DbIDMA67FCENB8Gq
	I=
X-Gm-Gg: AZFdTZcrQEvcKMGYFC1nsbWEV6tlwm6Z47q32eEpcBX2dWM8TK51ENfM8FRCOfavTYg
	X5sXGX77aTReGRo2eN9F/nKFzl7/rJeQm548roZ2WRM20krW6uSyTkNHWWwoVwEhPRAOuq6FF1g
	rkwUImFti+mo/7Xrq1wRLUVKup3g7LHliY5L3ShfErds/t+bxN+3JYTGV1gocLDGel38TU2z1W0
	cc5B/cUJwufOkSKWD38lX96M+puClzHPHYz+GeXArFAXS5N2KZ3k54W0cQbgvmw80ZRewFdLsFA
	H7YDV6ujKTWI2R7BPTag+oZtkRNikMmWzAtOcl6r1TnbVNXahqc95lUfM3xEvOXv45eF1ECzyBS
	Mw5bGKceQ1wJE+Xj9RzvzXdd/x17ifFxymawsptyIhCrla3FCOXl8WIJNFQy09cT73+QF2yOxCk
	ROcXopBDnRHE+Ljd0fmChj
X-Received: by 2002:a05:690c:6991:b0:8b7:8d2d:e0fa with SMTP id 00721157ae682-8b8e3402e7bmr12298307b3.61.1797774242059;
        Sun, 20 Dec 2026 05:44:02 -0800 (PST)
X-Received: by 2002:a05:690c:6991:b0:8b7:8d2d:e0fa with SMTP id 00721157ae682-8b8e3402e7bmr12298077b3.61.1797774241384;
        Sun, 20 Dec 2026 05:44:01 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eac80fsm21056427b3.24.2026.12.20.05.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:44:00 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 08:42:08 -0500
Subject: [PATCH 2/2] riscv: defconfig: enable ACLINT_SSWI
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
Message-Id: <20261220-riscv-aclint-sswi-v1-2-74488c884a39@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1188;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=iWL87hoHq/+eZ1oy6koppVbCGcaR8MRhdhpFFsP7q5A=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz1273Bx2Z2v9j6+PDVXDvlU8nX64WC1x744c/at7St6
 8LfXZxhHaUsDGJcDLJiiiyHj7Zkb33lE+37nPMHzBxWJpAhDFycAjCRPVUM/2xNTY7FSOx8Pfmz
 qyDf9ovdkU56K/t+M229pnL0v3Kz8BqGf8odm5f/a1r7i+tyAtsK/fLv9Z8eH1Iv2ZUzb0KP3kL
 7P5wA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-ORIG-GUID: lW0btNMaehU6sPWqsgSKjiRgE_JGDj1j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX+sA5bVzHb4sN
 P9Z0ixLTCX/xAYLmCmTrHlCDKznxtdU5haCubukg7KLzaLoLNM73ljWlO0FShXBDSJk4aiGzacY
 bH6x/pdhab2EmGHlBJDsqVnUg27r0+U=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b27dba2 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=AxKWgsLTJUqlUM5ksJoA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: lW0btNMaehU6sPWqsgSKjiRgE_JGDj1j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX65ZA7cQ82eKn
 LQEM8JGL4N47Ls+xKmkZTHHmjMVj5N0o4yUQuWPPCDF2VgWRuTCLAPqomItWCxvRsyuMFbKW15Y
 5fsrY9FS0AELui/xaBug5sLLcMyPGtmxrNgE0RGfrmoron3CQAiwy+6s4QUDZfbs0hReSqc0E1f
 M5P+DDwk9ZAcmRPwNr7t0m68d6EFlpmEsx0G2k/O+An2PoJYvNLY94dow3MqCiQxUk/ggCd0aad
 onkb8CIzyH6EYAU4L5GK82tFvYpMKdJxLlmmxDf5FkK033LH7Fxf67Q8nRuvXjA4D7XhNp9aJAn
 f6y0+8LJUhee7Af0MoZNCuHSNyszkVax8n7p//ysWKU/lqUl2ZvUXsZD1Lj+maIs6L1gXm9SUbA
 kAL+GT5UK6Zs5oNjetzzsbJqorSl/oaAKvbXaya6SgjLTa9KA61+KhCxw5Y3uPCjljiPxQBy1a8
 NkUChyMAXxMjGoXN/OA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

The defconfig lists the ACLINT SSWI driver under its old name,
THEAD_C900_ACLINT_SSWI, which has had no effect since
commit df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize
aclint-sswi driver and add MIPS P800 support") renamed the option. The
driver is not built, and Sophgo SG2044 and Anlogic DR1V90 send each IPI
with an SBI call, which traps into the firmware, instead of a register
write to the SSWI device.

List the option under its current name.

Fixes: df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize aclint-sswi driver and add MIPS P800 support")
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
 arch/riscv/configs/defconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 25b1b8f885ebf..da005f9d2cb5e 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -260,7 +260,7 @@ CONFIG_PM_DEVFREQ=y
 CONFIG_IIO=y
 CONFIG_PWM=y
 CONFIG_PWM_PXA=m
-CONFIG_THEAD_C900_ACLINT_SSWI=y
+CONFIG_ACLINT_SSWI=y
 CONFIG_PHY_SUN4I_USB=m
 CONFIG_PHY_STARFIVE_JH7110_DPHY_RX=m
 CONFIG_PHY_STARFIVE_JH7110_PCIE=m

-- 
2.43.0

