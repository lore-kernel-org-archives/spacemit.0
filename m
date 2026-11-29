Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795923232;
	b=BtJdj9oLnCuNTbegTEjNfNYnLbCwmhdiGG00QTBUNIPCO6E0qYJ+dE43qRMBiGiUgGXs
	 YlqtVwKpAfvyxqil29DywlMDfXCSMKxc3xnE+yObVxrbz0zlGgZnOXwph+NjkZYKF+s52
	 cJduWYwEtuajl2RvONcAvM6rVDCQ2WpBH3zjY3TdWsBAbQAmB9SuSK0ne9WNPsjUYxh19
	 /raGrCLwS9gpfeuoU8LUHn8Ni43MaJ/dEF2B30sKpwvHwUPt2CI+6/4ocIWh5aeUA6fty
	 rwiIr+oWxPzEcjUweISHL+xP/0SUBbPBQPCJX4vRgyuYX85lMJbkfxl/euvPAGr+MMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795923232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=;
	b=UGGZO7DQ7aKs3CheJOhtjhDIPrv4hYG0uuPSOUV+0aOV97D5UAZLtByaVIdFXfSn0Wd2
	 Fb/LNu5XDK0Aex0uOUiuD15cGLIMBXgLTqcbkxQaEjEOwADNZVKcl815/MbKxom3V/nLV
	 wa/YHC6D7ULk1X0Xqdk6hwGuqr//XY8XxBlMckb3NxRbxBPlmU/ZNsIC0iu2VSyFuofwU
	 PpszdXYGmZGdWoxZwitCZNcCXw04J4Ii2ttKPxbwcGdL0ifCz1Yx19oWFBSKtoBNMz33h
	 CITkVBeayI76fpc3yN93aoaBcSjZs0Bob+3TeZsxEpy6U6YyjZBqFAs7VtgOQp7KOwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvWwo0E8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PiLxCl3y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901B6606A31C
	for <spacemit@lists.linux.dev>; Sun, 29 Nov 2026 03:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 901B6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvWwo0E8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PiLxCl3y
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0H37d2690517
	for <spacemit@lists.linux.dev>; Sun, 29 Nov 2026 03:33:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=; b=BvWwo0E88hc4fWrd
	FffQ8OjK7PCoZiFcBEo2t/WfN5dt5J7NuWGTTpe1BF413W+EWbcMSlGCH3GN6ZA4
	OGca6N1s9/KvqAnjSmqdo0W8QYWemYjITsc6Xu2vmwpF+ZSPIeil/ug0R31AyooR
	wcSD4imQdLZ/1hDm7VkR+WEhXj8ZPrCnwpP2mn/uJNxfkPnBhOyBdK4szxolnTeT
	e5vLepoB4nmUUmsEpReJepZezjvIJwgItPoZDHc0icAa7nuvhqFsDrhY4+YuR8nd
	9TqI5IlQ8wIZz6O2euUF+XGti/GBKlBaa+ApeDTSt7EpryKY9pz0ZCgZ5yPc+Iap
	e0ZjuA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7nwste42-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <spacemit@lists.linux.dev>; Sun, 29 Nov 2026 03:33:50 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4f7d6b98eso135546057b3.0
        for <spacemit@lists.linux.dev>; Sat, 28 Nov 2026 19:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795923230; x=1796528030; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=;
        b=PiLxCl3yLQ9b/HOtNUvgCNA2hX66uKIq67on7DWZoG+Y2TAKxueaMaMTAhCzqCx+J7
         Expeb8N31ObijzRydrO8g76ywTHzwJaoMlhV/MZ08Ugm9i3n/t7ZxFxKTv2SPFH8GVUm
         yae+c7P3G9FUYECp+Ocoy3X4XFYqB+c70uUH5o4YDWafJRzagTfU+iJ8/Ax5hL+KssSZ
         Yq8MbXwuPGIgHwhD1r1j745Dq0UUmoR/HrnTOjN5K2DVPsxW01JTPi95TvvdwVf+9Pwl
         uDLXAacoxLqrsM/tUixM+ER56a5gU7LUiRMMj4YolvVW44wpvhAxYOQ8NhZNL4QYv2Ov
         dqqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795923230; x=1796528030;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=;
        b=MX1jmWlTOPmQ5lxGmgQKfos/Ioz+W3mBQ0fp0uzOCLCUU2khN3sSZtkEgNZKrqUdpN
         YRRlKq8vLj6qVWPbBWpuuaiSl4RkVk6qkNgMt/Jg7FEwl7t7hZGGE5IYV2QpTh7mQvwu
         C2qvTIBoiSVUgXfmURWgDYyMaN8ciAMmU7TMReOH5qqpaa3sebn5rlPdmxtCx1JmC1l3
         BUxVKpPre98ZqVKS71mT7oOmrDUpNJ4HTT6amsvhvh54JsvrOgo4udbkc/KFVaR4LpCV
         Th5sGMhXalhZl2w8A3UfGZaS+9aQW5kUrbqgrkj/9VHwnCNrNTiatctmUdgjW3L1cU3a
         u6Fg==
X-Forwarded-Encrypted: i=1; AL+hErFux8u2KuvCQ8guzMj4NRBN4JjypUYZiaQYc3PLiq/aXWDaeVOeaNKNA+C+n+C8bOxLP/9KhrFRZQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8TtGOrarE14i4H4V9vIlFzFGIH+A9mI8kSkXOHU1SJdxhozzzO
	HEKHDM06FougpEnxGQqsHIDAEe/+yY7zs2qNlnhaHCBf9gfqxb3uwozG8DRfs1lCUisaP61LInr
	byR0Qdp8Sqd7I4w6htlIp0ajec/S6EwBWSYaCgHeS2RxDSD+LEEfYFd5tMz5gIg==
X-Gm-Gg: AZFdTZdcJ1dcFq9WL8KXwSr1lL0zCkYHqu+rgNFjCHqQz18moOPEuXq0f95mpPm5jyc
	1IeOcngzYKCLIVvrEorQnJmyxj8Wr4smQu++TFGTgSMts+S/Ix02Fx/8tRwi/dtuuuiLL/z60/z
	El1bFZaaxXaKHjUPj13rX8ZqthzaUSEiuKUkGS3WZ0nRB2VrVH6pg3fZFbIoFr6ZpeeNtANddIP
	TUUYhwuSadrZRwXRdmhfP76KcvN/JJySYNOAZK403GouPYQHr+pt3QgNLh6ujQaqgOyhVlz8zQd
	OEkh0MwmJtaZd5oeYL7oyh+w6lrvK7eaFMHHpZSCtzSNpZRSaqshgmpgdR8xqcnfTOWT2izZN2x
	wP5A8/sgRMrWhOxvf0J1STgH2QYDrGA8EOGq8JB8LWQGqiBhruh//KYR1wDvRpK1lfJ0fsv699T
	lrZMhM4sXX5Q==
X-Received: by 2002:a05:690c:a40f:20b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b5635b5228mr48472537b3.9.1795923229709;
        Sat, 28 Nov 2026 19:33:49 -0800 (PST)
X-Received: by 2002:a05:690c:a40f:20b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b5635b5228mr48472337b3.9.1795923229226;
        Sat, 28 Nov 2026 19:33:49 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52033f617sm110791247b3.39.2026.11.28.19.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:33:48 -0800 (PST)
Date: Sat, 28 Nov 2026 22:33:44 -0500
Message-ID: <31bf13bfae6d7778f472303bfe101b32.guodong.xu@oss.qualcomm.com>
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
Subject: Re: [PATCH v3 10/17] drm/spacemit: add Saturn DPU KMS pipeline
In-Reply-To: <20261121-k3-display-v3-10-ec419e8e96b8@gmail.com>
References: <20261121-k3-display-v3-0-ec419e8e96b8@gmail.com>
 <20261121-k3-display-v3-10-ec419e8e96b8@gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfX3JYXyTwA+BMD
 m+2F4Dh2rxpgcvKFoZT2rwF9hCQkZz2QN4hQ5Ex/vdB0r+M/lWutTWOaZIrQyZwZy8htfCGnJZs
 GlbzAht9mQQ6/hGg9jAXltk1z1QssNGonJwhwJnh1mtdGTvrVHBaXqluzk4BdDklDaXmhwhcm7M
 irOdykz6dl2QQbF7/wGW732g6FFhDc5a+KR5Kc3WA1MlcJK79cTkDfixz/ScjZf5mCm71aRBl7h
 yeJvB1gpXDXwOXHJF7bJ7GAzrcreKXVxFhvnKBfzP2ANRVQoaaCVkR+Vn+tZ6vyyO8YVPOrIfyY
 guTa2uQsssd732YzzdB/fwbWWNjJKfJMEfefewI+uzmUSgZ8MRXTT/hpMvw8FgXIXWI3KOZ3FQA
 b4wQi5cyMhcngJt7nip12eCDACTF137uGUveqeaqJu4n6XRT56pa4w9ZA6gM7wB/rCvg48rCcUd
 VDqD8yHTNGvVluTHWuA==
X-Proofpoint-GUID: mQReE7uQ-weKiLM2f9yBDyKelTkzGrwF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfXzbBbS9Gg6b62
 CV7gVFkUsZ7cW/oC50T0SgpJRw7jFHWeXbUY2aF5So5HH6ODzX9eX238aNxTj4Elf7EDAvwWB/X
 z0QjgkbKoF8G7RdlSbkm5R3cSjVg0b4=
X-Proofpoint-ORIG-GUID: mQReE7uQ-weKiLM2f9yBDyKelTkzGrwF
X-Authority-Analysis: v=2.4 cv=To1zFzXh c=1 sm=1 tr=0 ts=6b0b9d1e cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EeVw9TY5Ke_yehSuVZUA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290013

Hi Cody,

On Sat, 21 Nov 2026 15:40:49 +0800, Cody Kang via B4 Relay wrote:
[...]
> +static int spacemit_drm_master_bind(struct device *dev)
> +{
> +	struct spacemit_drm_private *priv = dev_get_drvdata(dev);
> +	struct spacemit_crtc *a_crtc;
> +	struct drm_device *drm;
> +	int ret;
> +
> +	ret = aperture_remove_all_conflicting_devices(spacemit_drm_drv.name);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to remove existing framebuffers\n");
> +
> +	/*
> +	 * Bind-scoped, not devm: the aggregate can rebind without this
> +	 * device being re-probed, and each bind must release its own
> +	 * drm_device.
> +	 */
> +	drm = drm_dev_alloc(&spacemit_drm_drv, dev);

drm_dev_alloc() is deprecated. Its kernel-doc in drivers/gpu/drm/drm_drv.c:
"This is the deprecated version of devm_drm_dev_alloc()".

> +	if (IS_ERR(drm))
> +		return PTR_ERR(drm);
> +	priv->ddev = drm;
> +	drm->dev_private = priv;

So is dev_private.

Guodong
