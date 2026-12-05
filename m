Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449018;
	b=gdN9cvV2xLs8qyJAMUCSzIRm9a7tvuTT+O/+TSgTCwhkFsMiwvL8lsl2gPxXC8H5NXJR
	 s/kVEknhDgtZPuv2HcxX34TUvYMHl+HCPbXNN7Qy1rKdUS9KSey4YM8zvyxH0wqVTQrJ7
	 w+xjrnA1Qw8gNkQlwQCxWOcK5gvcxIE0BbrrOmmzqmSUpWqf9Ie4BFfpG3EJ4Z1KXEIz+
	 hsTfwifIzLuukYeHjXe+AQEnBOt8V/crmuqkK783Dqn6hY2RA1WDrB3NGW1Vi+p4wAsVA
	 johvWe2oZjwB8bbYsybQ1ykRiyk/zsblatscmnn6/GFu0zmSC1cRLdkCCSzHNuept8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
	b=Pgm+HO80atg2TQ7t+ZyMU3tXEjr9VoMiMEBk3nFw4TZcA2L2SGQlgCikxjc4Q7ugJNOU
	 0f66Mj0OZeQIsVh3I2oH9hYFN8grrgCdnSfY1FrMCl92oPzGipr306URie696CVZ0yzv0
	 OgrmpGqbopBnk/MUMwURSjavPqiZrfHo2rA/o7U7fbUwUjUS5pesOWfaiPNQVq9Azt0hQ
	 PmxfCs//XZsCAjm6d9voM9a404pUebI4lmfvIpRiYYWUYJ8pe8cCAQcH7O45ruUuBH8Nt
	 GC6yXUoJi8bBpZr4a+rrk0+OQPpl8vT72SILjVF33kzO8em4EbcQlMVT4AZkzZrhsdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gu4Jzb3U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YgW8iV4v;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F11606A32F
	for <spacemit@lists.linux.dev>; Sat,  5 Dec 2026 05:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F11606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gu4Jzb3U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YgW8iV4v
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55G3V21650718
	for <spacemit@lists.linux.dev>; Sat, 5 Dec 2026 05:36:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=; b=Gu4Jzb3UX/0jStvm
	2r4BnlhZlWjv/Sqp+lcKJbYXUu6+lsNPDxzGH/h05aaIn9F3q/PO+8W6nbPJjbkX
	/pzr8HxHK4LBm8CDAFRrVme+HVog/fERWpiZDxKVZsXwIxKpNGqbr4Ozl26+eUvv
	rsHZsnQych8W9NuQYTz6txnK10I0jn/7vaY/Iipr+EOtAWV1xI5EcLTgR0g174bE
	39hTKlSteOtISrJxDvBfVrku4i+9czkR5hmhQZrvSlRek9Tx99yZkGRnyEfutA3K
	ICDS6Z+FCrfaod3fcOYKoTOym5QPJw/PbLqDOMUscAOzMU2C227DCeEVPJ3hNZ0s
	CV6GDA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwr3ut-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <spacemit@lists.linux.dev>; Sat, 05 Dec 2026 05:36:56 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdec55db650so901816a12.0
        for <spacemit@lists.linux.dev>; Fri, 04 Dec 2026 21:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796449016; x=1797053816; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
        b=YgW8iV4vm5rendNuSArOAmAzB+Z1wS1XhlgK5KWRu14/r+EdhhvzncBqSYkxwiEBfp
         x3yVmGI34JXez90pEZAsVkvdyzktMygKAisFIhXWWMBBjdMifghlT4hPqzJ6MBOef1Ej
         UHdkgyRUtn6WvbObPBbyjFlt+L2Y4pfkT71iYMoGx7k+5wC96S6+HI6pkDc9rGYB8Bd3
         hOu44GsOXeFcVzafrAbgRdWpu/aTNCz7xiezi68Df7vvwAPvqdSR3csDcJWP/BNYwUon
         lgNxwAtV4/GS78GlGIZd51G3FgHSVWNThGDAa5L3+mIkJGMu49Bewmj4vGrElKOcswtI
         sPjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449016; x=1797053816;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
        b=tnLvsErdzRp5eExIPr3mJQJfobM56Juqjs3s8xEweUjdCeIGdzrZ80i4keQbyDd6Bd
         rB28r/hvguc45Ku1ucrjersTOjXVI0K3/2UMnRMEKDPaPHGvU1+GogL15tDn2fwSFNEf
         1p2N3IJyeeXHhCBPa8Aj1fDGs6mzwC9BNwSU5iNlGoqx+AN/agZdnSv0MUsaadkgspGU
         wLbYSuqJ2Rj35Io+N0626a0fq116/n7svB8dfq+AU88cAUXAEr8xDjGEwmGnR3a3NkBc
         grmMuHvBQ86/B6hf6kWQjL6Rf/jip1w/XSnC3pCsS5YubACpx+NLwyfqK8MuXxavuzHG
         kyYQ==
X-Forwarded-Encrypted: i=1; AL+hErH3AXBy+qN8QZa6RYtj4qvEP8HH4+jBVP15v1xR3ecXAyTqVChZdXCi0GkU+wEI0riTSkxK+S8q2Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGGzCn4Y9ivFlY2vc9lC71tRZ4DL0WB1fz6iEn1xPJ88M4eJ0Z7
	bLXCDJ+kWe0xlNfoQcQV9v1phkAgCsNSmY2lWcnrGIl5isbQkP9Lzt7zOOgUWD+SHCV0dIAeUaq
	A+YUYK7nCZP79JPCwaPC284dZFvA6360iyZlP44Mv917BfHpreWJfcDW+ppS9fQ==
X-Gm-Gg: AZFdTZfYahMJLHESIHZfp/xR4rUYxn4S7glMM9pKxCv7sfOTHxCI5QAldTO1ESAHoL1
	C4euNtBWKk4OiOpT9HBoCqVxZhcC67h53KScYpG+M8h+QK6X1Mz22qOTnN/gXBs3TP8QjtxPRhO
	uGOVsAdhMim45sC1WAtPN5/K7T4IVAw6t4m28TkWs6aCc5c65+b4KCqd5uVDAPqaxF/0RUE9hdD
	xFwFZy4y5vG3bQ5IwDIHAmEaiP97IicYiy9k6SK3We3kriMU2Fj4TYdODK1Qvjj6OzTu1tdqM4H
	A71l6oUoK7sDnv+raoOoBJAs58+HvC0VfsixXWSFDWL3N2UjeURzjWG1FxoND2k/ykRclNZnZd7
	kT+pdKBbhIUBOelrgYn7RJbf3ktwKTVpFp83PxXBd5oTlMVT/n63aVuiLYzWGvHFaKJLo4yWchh
	2357LvPp23Lg==
X-Received: by 2002:a17:903:19cb:b0:2e9:a090:dd69 with SMTP id d9443c01a7336-2f1ba1b4b9dmr37010675ad.39.1796449015261;
        Fri, 04 Dec 2026 21:36:55 -0800 (PST)
X-Received: by 2002:a17:903:19cb:b0:2e9:a090:dd69 with SMTP id d9443c01a7336-2f1ba1b4b9dmr37010475ad.39.1796449014619;
        Fri, 04 Dec 2026 21:36:54 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7962452sm22713765ad.60.2026.12.04.21.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:36:54 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:49 -0500
Message-ID: <0631148803151ec032f09542477758ec.guodong.xu@oss.qualcomm.com>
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
        James Morris <jmorris@namei.org>, dri-devel@lists.freedesktop.org,
        linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
        spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 05/16] phy: spacemit: add Innosilicon DP TX PHY driver
In-Reply-To: <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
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
X-Proofpoint-GUID: yAks7ooQvdzVoSN8DVZsg25JzHKg9QmA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAyMiBTYWx0ZWRfX2oiSX1d9PF0N
 JMNgGJlAPjRPvxnLEP+3a9QOIPOEVIMV7CT7//Xtx7TDSEDDg/oD2mQT3DTm4U6Foiq7Tr6cIko
 4YjL60GOBZtdJAMhQZ0N86IpOtm0+gU=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b13a2f8 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=5S3CA2cioSLLhwxDJU8A:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAyMiBTYWx0ZWRfX9LMRjLiyKImT
 dvWqnX7PeAAujBit4hEtEP6OAwdzJzaAS8cTvXg9iUN7t39Bwi+PNXlzcF4oPJ0ATWq+UebCPcE
 z7oX6aG7gcT69r9rIZ/R5tOLxaK43R4fhwL3W3x73DU+Riw2DLwk4fzFpe/2UDOKNVnDFkD7Bec
 QING6CHIsJaoE3CgyOma5R3j9OZWHxhW4gR7lYNX1X6qcWxYN4ZEpVgGPApjJR3l2HZk7mbz7+1
 nXnkqcDd6nIlX+INZwDcxnh/pB7drTkCpHfNASZGPwulBbd89+pRUSYeGwN5UL+3vlbuY29f+Vk
 xAUQyCGFx3FxHutBBOuI2SP7yVXLUSfKkUP+1yfpOcBVGEHmwC3sjr6v+qkmjUhSROOU5o/nIEE
 6iMAJ6rhjqo97drP/aqZfftXICS4rt4u9FGdpxeZg/zKkYm4Avf9qvfUA6CNeY6NMAP/aoQBJ9L
 PqgWB0481kljnpAaG8A==
X-Proofpoint-ORIG-GUID: yAks7ooQvdzVoSN8DVZsg25JzHKg9QmA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050022

Hi Cody,

On Sun, 29 Nov 2026 20:32:17 +0800, Cody Kang wrote:
[...]
> +static int k3_inno_dp_phy_power_on(struct phy *phy)
[...]
> +	/* The pixel PLL may only be started once the MPLL has locked. */
> +	ret = k3_inno_dp_phy_wait_mpll_lock(p);
> +	if (ret) {
> +		dev_err(p->dev,
> +			"DP PHY core PLL not locked, pixel PLL not started\n");
> +		goto err_power_down;
> +	}
> +
> +	ret = regmap_write_bits(p->regmap, DPTX_ANA_PREPLL,
> +				DPTX_ANA_PREPLL_PD, 0);
> +	if (ret)
> +		return ret;

The error path above goes to err_power_down. I see no good reason why
this one returns directly.

[...]
> +static int k3_inno_dp_phy_exit(struct phy *phy)
> +{
> +	struct k3_inno_dp_phy *p = phy_get_drvdata(phy);
> +	struct regmap *rm = p->regmap;
> +
> +	regmap_write_bits(rm, DPTX_PHY_CTRL, DPTX_PHY_CTRL_XMIT_EN, 0);
> +
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D0,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D0, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D1,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D1, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D2,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D2, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D3,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D3, 0));
> +
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D0,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D0, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D1,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D1, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D2,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D2, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D3,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D3, 0));

Why not take the same approach as when you init these lanes? Instead
of turning them off one by one, turn them off in a batch, e.g.:

	regmap_clear_bits(rm, DPTX_ANA_TX_ENABLE,
			  DPTX_ANA_TX_EN_LDO_D3 | DPTX_ANA_TX_EN_LDO_D2 |
			  DPTX_ANA_TX_EN_LDO_D1 | DPTX_ANA_TX_EN_LDO_D0 |
			  DPTX_ANA_TX_EN_DRV_D3 | DPTX_ANA_TX_EN_DRV_D2 |
			  DPTX_ANA_TX_EN_DRV_D1 | DPTX_ANA_TX_EN_DRV_D0);

Guodong
