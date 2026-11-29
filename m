Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795923101;
	b=BT1Vdpf702VMkdLLtoBbeGZot03PrY7jdCVr4Ayv/t60KA62HEANqv/fvTjf7MWKLmWt
	 XoKYXjOxAFC52qZUm2a8qXNCuHk8snPy9vuNJCl+eYsTqpqDlGWopC4zdivIzab4xfsHM
	 77ki6xt8+R0/3EKKeCMgTwVKQ91UZ/ecJw+15Dd+Huz+b02diaV8mA3THx4+CSLoVA4rR
	 /SoaKb8Z+9Km3Ayp8TpxQglCkuwYIFzzhqQ4GYKNeH02so1aBHLh8csccj/xov6rWV/h0
	 dQ6JQn8mvlqCjdj8zuA4l3lRmXQenog2MfCNlL3+OfRirYdkEKZ7V3powk6SgVgKDJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795923101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
	b=WzIAxrwxWe7ENmy4MYcCrqU7BD8MqgjUmA0AjoZlvW5jOwT2/fugQF/i15XpPanf79w8
	 gB/2U2lRykd3l1SEi9csUJFXAaNrWVJj1jPuecxF2t5WvYgx+AErI3n0La/ZAIWUKyuaq
	 uPuJHpPcV1tfKtklEu32K8lpw7uNtgLMe6ZM7oG+RrmwiFbqlgC5hpewUCdeZGwmeiYB7
	 FPId9rDjk11nbXU22nR3EtkO1EtEa1GDf4FGzNxShY+CfNf7RJGktRkaSE01zEay6UeUn
	 dj/5coNFcXBHiqr6E5g7NleLn02Rld7RZ2VNxTq7DJ6bhHjwTaxXrSsJSCbtYZLUHmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m8jCIbkm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSLpnBlk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32C8606A323
	for <spacemit@lists.linux.dev>; Sun, 29 Nov 2026 03:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E32C8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m8jCIbkm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSLpnBlk
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0H8Wu1804009
	for <spacemit@lists.linux.dev>; Sun, 29 Nov 2026 03:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=; b=m8jCIbkm95kcq2BS
	KV8VmEwTJHLcIur54ZEObq/LLRSTiHdOyG6DmWiJG4E+IO3uBqQ6qJZCcL5Ss0NH
	h/hTwNV4XOR9WQp4/JZcuV6jFzBIpwKq1RWo3VvaaEfJxVOJ7y4tl1X9jdKFsk7D
	D2w4+yxePfx+8woRRFOGJ6jvFiIEpyuVYf4m4q7Tfgx/3RpdmybXM9q3RWbso/Fz
	iIljjlX0D5n954DXE0buiUbxmgFK54YIGXPiixizmo1mIy3+x068fPoXYOkOrFAG
	KiW0rhJaW5Isc7FaGQNUTIdc5R8ibgZ9Ir3AzknDYZfLp5K06dIjJgekeWpzBs+u
	vHnteA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqej4vn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <spacemit@lists.linux.dev>; Sun, 29 Nov 2026 03:31:40 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b50256700cso131021077b3.3
        for <spacemit@lists.linux.dev>; Sat, 28 Nov 2026 19:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795923099; x=1796527899; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
        b=MSLpnBlkNySuANyoQwRnRCY4O8uaLekTdeNclY+gofDQb4w8g5AHPYvvgQHA8ey1iQ
         TiIkGVhm5p9SzlOngcobHFATO+5yRxxYRR8SM+X2131pVsGb487NbKUnqHxoTOoEDKnX
         3AHIxrs+U5akv/QspwDgBGK9ypFm4T1QxWFC+4MQvjaK8aH/EoCPk04fmmt+01sH21b1
         k9JnHE7Fw2vwZUFy3q8i/ZvbQFKld57rVf9OkALh9LstMrpgZIC45Ucs0zVi1twOuiUW
         YcXXvTc9Q/RWruKm080R/lae7e5mMjkWWDHQ8NiQV4uTuerqMAN2ULyeqS4d046Hwi7F
         4eLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795923099; x=1796527899;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
        b=U43Z8XAvOI31b1LLWiVcufLRStTZFHmeYVTadwAIMyYxTO4h6CwCtZwXUu4H6e09cX
         vGVcc1Zbas7uWTZnMEIrZF11NsYOHytz4Ix2rSJtS1yESlKY+18ejPxDynl2Bhs20fRp
         4Gt5cD/4A7qyNZXED1DpSM1xwppr51Ct9jiKxAlonIpogbVQq2wFvci3c+7MDN5PuzUr
         fL86X/0tMtuLLC7IRQ/xJurEXmbjC5Wb9iuyq5vs9RhayezVUGrzm2UtbBeMwPNLHs8C
         z1/pLjPeehfVNz3NZ5sH70r5/SI18BkkDkM2GWWP8LWBtc/4Onz/2NC/oS+KgllKateU
         pqHw==
X-Forwarded-Encrypted: i=1; AL+hErEUaBk5xz72cFUcWQ+3NX4KXe+J5TpyP26RcDXJzJnRtFzzzbSEcKKVSa2naBCw4woqu4aApW12/g==@lists.linux.dev
X-Gm-Message-State: APuU4Z95kttK1a8O2o+DnsfbaJdnv2FQ3KKuShixkrRxM+zz/gpqXrCb
	GZNz2VpFcpJuBK0t8iNAOuUvMGs32+01qv0NmcXWrRE0t2xMc5xajhHmSrHlFe9frqFVMD5VcOI
	rdnIcHLHWZt50xERlJ/4T+zyChi5UepuI4M2F7hUuRJm6zW2BZe5Gsu89zcyIKQ==
X-Gm-Gg: AZFdTZc9lrtWtv3fVFyIOqlh9AO0A4rUDdBnVxvgJSZDZd96KhnYyriJHKYgpy80Zx4
	vRFfC5ovtnfngXwL0O2RwvzK/DBJBSiG70JMyyQscbQJadl81AVm5MjpKBl2cU+F/dovIjsHfar
	RKfYsWO+QlY4OYp10CHYwqEkRAbND36scx+2/ln6c/MjAKP+GzcG45d/M7+9YGMUBzXmDkbP7wP
	NT4PMWUS+A7ha3yKcq719AB4JrZQuuzZagk1xUUNdV/NIaTe13XR8e/nQ+jFiC6jQjadmAA/lUD
	cMzjPD/219GjLH0Xc3JatGsQB7dMLLQOb0hFYG67ZQoWoe7SgQt5jIoZ3B/eXAp8kXULetVlC7B
	qhSe85Zo5h3PnS8e2d8nU8MsMgLt0/t1xLr2807tumwTNqAb4/hRZ2PHTSH1ST0KpR9j9QfxSZ4
	9TWtNoDWpAlg==
X-Received: by 2002:a05:690e:1698:b0:67c:831:4a2a with SMTP id 956f58d0204a3-67df445362cmr10497401d50.59.1795923098814;
        Sat, 28 Nov 2026 19:31:38 -0800 (PST)
X-Received: by 2002:a05:690e:1698:b0:67c:831:4a2a with SMTP id 956f58d0204a3-67df445362cmr10497381d50.59.1795923098081;
        Sat, 28 Nov 2026 19:31:38 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33e01e1sm13324388d50.23.2026.11.28.19.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:31:37 -0800 (PST)
Date: Sat, 28 Nov 2026 22:31:33 -0500
Message-ID: <96f49428e3a3f9ea4e58ae8f85bc66ac.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Cody Kang <codykang.hk@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Yao Zi <me@ziyao.cc>,
        Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        Icenowy Zheng <uwu@icenowy.me>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Sarah Emery <sarah.emery@canonical.com>,
        Ze Huang <ze.huang@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Cody Kang <codykang@vsit.ai>,
        dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
        devicetree@vger.kernel.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 09/17] drm/spacemit: add Saturn DPU hardware backend
In-Reply-To: <20261121-k3-display-v3-9-ec419e8e96b8@gmail.com>
References: <20261121-k3-display-v3-0-ec419e8e96b8@gmail.com>
 <20261121-k3-display-v3-9-ec419e8e96b8@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-GUID: En8xTJHQTJg_TjamntspTI6IQ03DYDco
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0b9c9c cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Q4ON_txRMTLcrLp_3zoA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-ORIG-GUID: En8xTJHQTJg_TjamntspTI6IQ03DYDco
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfXz/0Ko2lFuFrY
 vMQfSNYsNjaxR5X0iTqbWoSqAQBicj8oRumbDj9KIbT5TXKwO2qMsPk+38CeBa6FMeWy7k2bIxd
 R7mkBK1hV00KnnucdVjDLyxcD9WQ4wP2m8IXe6qBh3iNva36p1v3luFDg8f8L9Yu6PyL7J5gw8s
 x7+qIC8BpTJjeqIAUx9UJoVTDqg1wHxa+acrxaCOyH23DyK3td/5W6ict0dFYjV6perR9BMiM7d
 KlIfs4M2h6/+meuWBYnUt+hVt2+huUUu6TE06wQKlVL8J9B0xDHOEOmWQC39En9HsO6hOpQ+nbU
 Pfr+9DdbckCnFD5ECsUWJiUqMAPPDR7OukhbNm2YYVaIYU2Qvr6OQxvjzwaLVn444kCJLN+1rOf
 aiyOcS0Cxzy6JRhTFvVi2ACjoF4y/4/zeQ5TKhaRvPOU0AbOgY0FYOxDvFjw2mfi6Z2OtOExWbI
 LiOJ5XBHOBvKVhkJDEQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfXxLE+7qWU61lf
 nTZ7Xb6RF/wSbfaHqCjKZcUK6ZItG//dOSGcC/5vsdi00U2ubaqBqYhQZjXrYPvJU+7R5t/WxRr
 TiquSdTc+07ZOT1QpJAH0lHlqMaat10=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290013

Hi Cody,

On Sat, 21 Nov 2026 15:40:48 +0800, Cody Kang via B4 Relay wrote:
[...]
> +int spacemit_dpu_enable_clocks(struct spacemit_drm_private *priv)
> +{
> +	struct dpu_clk_context *clk_ctx = &priv->clk_ctx;
> +	int ret;
> +
> +	/*
> +	 * Rate left alone: the mode's pixel clock is the DP PHY's PLL. This
> +	 * input only has to run for the "lcd" reset to reach the DPU.
> +	 */
> +	ret = clk_prepare_enable(clk_ctx->pxclk);
> +	if (ret)
> +		goto err;
> +
> +	ret = clk_prepare_enable(clk_ctx->mclk);
> +	if (ret)
> +		goto err_pxclk;
> +	spacemit_dpu_clk_set_rate(priv->dev, clk_ctx->mclk, DPU_MCLK_DEFAULT,
> +				  "mclk");
> +
> +	/* The escape clock only has to run for the "esc" reset to propagate. */
> +	ret = clk_prepare_enable(clk_ctx->escclk);
> +	if (ret)
> +		goto err_mclk;
> +
> +	ret = clk_prepare_enable(clk_ctx->aclk);
> +	if (ret)
> +		goto err_escclk;
> +	spacemit_dpu_clk_set_rate(priv->dev, clk_ctx->aclk, DPU_AXICLK_DEFAULT,
> +				  "aclk");
> +
> +	ret = clk_prepare_enable(clk_ctx->dscclk);
> +	if (ret)
> +		goto err_aclk;

Could these five calls be one call with the clk bulk API?

> +
> +	return 0;
> +
> +err_aclk:
> +	clk_disable_unprepare(clk_ctx->aclk);
> +err_escclk:
> +	clk_disable_unprepare(clk_ctx->escclk);
> +err_mclk:
> +	clk_disable_unprepare(clk_ctx->mclk);
> +err_pxclk:
> +	clk_disable_unprepare(clk_ctx->pxclk);

Then these labels could go as well.

Guodong
