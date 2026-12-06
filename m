Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796536075;
	b=bHuMc+ebY1BjGj4Sy9JPRpu2NBLZ454AkA/KjcTclUADTrE7fN2Ltk8/DpB4nwnRsVVq
	 lNSF6DCe6yyj0B8Qsdnf+9m1XbD51HMUiI8bw3oEG/cN91mPA5vQWxj0PAqcQBtnr+bp2
	 uzu3xZdRwfJb3lt1rEXmPSrQExUxj/Cv8OgpQ/ZnPu0mcLGN1hA4UTShBW5MIXKP/pXBv
	 +dDxCZ+JGAsJNNfa7v0abL8fXenEk3Sv+9pHNYCC22sXWdveY9OvlbSovFAkSYxhkUQoo
	 0E8AMBXE5OIGppuefmecId+ooNbhm5veso8sj2GRAgL6L3TLoJvv7nGBWtDD2KfSNhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536075;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kZv05sdfVeVHzEA80k28eMLFEdYnY+RsolBXwzfwcrA=;
	b=ZUGlI5NkmBPhFHrq5ixT8nX6d2U11OH7zoMuyDh6ARupsXcFS4LuFxi+sbMstNTtRTCD
	 HOd2CGfLAP9gqtUDykcDP1zz3FOsvpkors4+EjxgBpe8NhqdZ4X4Sk1FwlzBcKQ7TFJJ4
	 QK/viQicvQ70IXRioZHXwYGyLqH+hopvIPJzu/CBn0D9lxMURBH51MTxcB8CM2tyqQ0cI
	 a0X3wq/X2OtB98gzltCVnsNEIxnajfWnuFIBl8VNwh4bqQ0E1B/nbYUOIwcPDee1tMrAY
	 gd5Bx0kGgXYBXZbJCWhmULwEuSuq4Efh3rCPRER4sNecvM4nDQoDh7GKQk8eGp3Ivvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i2EbZh27;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AcqLemNm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D23606A322
	for <spacemit@lists.linux.dev>; Sun,  6 Dec 2026 05:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D23606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i2EbZh27;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AcqLemNm
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B63Q4wK1663635
	for <spacemit@lists.linux.dev>; Sun, 6 Dec 2026 05:47:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kZv05sdfVeVHzEA80k28eMLFEdYnY+RsolBXwzfwcrA=; b=i2EbZh27eR/yqgif
	2h5aBTflVMFiwUmXh6HPuWxWan1SX3UktvhaVom7Quga2VqgwDFzse+iCbh4TLXl
	Sx55HVT7m6v0EGYoyJJ3ZyD/Hk3iu+n5I4LdUPrCGA4lg/vjsuey3sKHyWwsWWp1
	S58oxm31Js34I1Mbia1PNdYBb8dabFTdKA3CB/myuT4pE9Uv0D2FfLvohnsEgv8Z
	29iBhLwl/4cSa8ECwzXkPlYnjmiaeZuRoMMLTowoMKV6F6lOksjgccr2et0c800L
	JdB1ByC1EyS+ntniAgqLwWr80L3qbUOa7/u2rPQqzmR5I1zIejZfrgiJ1B5yd6Im
	f3MkCg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvtxan-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <spacemit@lists.linux.dev>; Sun, 06 Dec 2026 05:47:54 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd65070d3feso1236548a12.0
        for <spacemit@lists.linux.dev>; Sat, 05 Dec 2026 21:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796536073; x=1797140873; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kZv05sdfVeVHzEA80k28eMLFEdYnY+RsolBXwzfwcrA=;
        b=AcqLemNm8o/FpnaqFEmYnDDQxn5Q+J8bNgm20FnrZ/GXZYfhkTCQbNJ8hfGcHaokfe
         9GNJL+KXiB6L0vMQ5HgAdce3vvjNRAqGs4Uo6RDSxxOBEzMyCNwSy7keBdlzxN2yachS
         PrGJxhjNsYiL8CSicCYa0Iw5FiFlQnCYpnFwaEw/790YDGoY9Q7GMzSaAOlfIkdhO3bP
         1+FuDpSniaP8PBRSiCumKCsG4BFmmjLcWPeLIRh5MutJNBnwyKUaVfo7HGC9Cm7xDZYn
         h/7b4jAwEpNYqutRRfuTeaAAcZYwqa8rjk1XAP92ERVyXtt1EKdoxnfeyAHChTzQFR16
         v/0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796536073; x=1797140873;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZv05sdfVeVHzEA80k28eMLFEdYnY+RsolBXwzfwcrA=;
        b=mWWVcc4DAp4rX/5AdE9dRGLlQI1edC+lhu/2c/gGfyZL80O2LJnX6+6iE7dl41Yv40
         cPjtiTzKRKKmR4D6D9G94R0D+0RxkCY4IQzn+elO1O4InF6tQQC+yN6gXNUqOz1nEZ6m
         8d2irzUc25H+aXtTC8ro4A/2OSDYRuR+dkTDsBGVmndyvYnbFQWYgW4P42d5tz/sOGHz
         M2BYwF22IyO3sFpYlmt/jsWjWGg6n4/2kDNbhybcjBKOB3E0/I23r+sK4UttELjLNd0S
         KVrfYfHkoTKI68JgXU5At7R6PYFpRcsiiHzS3zBFfH3e9BSmlM2cwf4JD8Oj3mIf19Y9
         450g==
X-Forwarded-Encrypted: i=1; AL+hErFxocw2WPkP6I4Ko5it0yOHz4C8DiKvrjvH6bf4+b6naDdBc4VRhpfu4cPeIiv/ORsjEcIXhembfQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8IJMM9oC81Oq+9uIlr3DrqugrT1hUCzVUD2fv+kjTerZRAQmI+
	3CHgOoym+8MwPcjyOnZe9NApPuSjC1QdgJrgRv7pXxdf4XI5D/q4sRhkAImfdSHHF4n7aGD4bmP
	+QnRebvZs227yzEViR1ZU3o67aFRhjDNOINFKufY0HlWWbiY04xBX7X5oggQz7LAc3HPEyOWQ1a
	o=
X-Gm-Gg: AZFdTZfRy/BpJg5ww1sq7F+rNMDnSOHLdSEuGWXBttjQY8hZztt1lfJNDVHEiS92J/7
	0TmQhw12VZI8mXUwyolhdVsg/HtPdjMhYaODPPjDlG0lnUFV51GHVndadqYIuNoI0yBjShTPw2h
	Uw41Ba69eIJsXvVPJ/2UItmx5FbnYZE9zt8cVE3O/77+z8X38w7UW7tnx3oDFMnT23agr/Vj4L2
	rd6ZSDrHWT17ktj1OmqSUhr/B0KOuY5OBlH9EQ9yGCXZSwCDl5PQyBY31qKzj+VqyoJz881zZEZ
	0rKryE0x4yYjrwUDlaGE4NltL0SpojgZ4sHKWOXUMQQn2OZ4Z9XCCU++xAtkAgQ80zg1riymupi
	0S4pOket+yQuI1K3sIEB+7WIZnzFKYxMdhyGCA0ljqXtx34vuMnHtag7kbcOLpj4qgElbid2aAk
	PbI2NPZNqBWw==
X-Received: by 2002:a05:6a20:a10e:b0:3e0:df21:9df2 with SMTP id adf61e73a8af0-41561339c8amr5508387637.10.1796536072631;
        Sat, 05 Dec 2026 21:47:52 -0800 (PST)
X-Received: by 2002:a05:6a20:a10e:b0:3e0:df21:9df2 with SMTP id adf61e73a8af0-41561339c8amr5508376637.10.1796536071977;
        Sat, 05 Dec 2026 21:47:51 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123564738sm3360578a12.6.2026.12.05.21.47.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:47:51 -0800 (PST)
Date: Sun, 06 Dec 2026 00:47:44 -0500
Message-ID: <dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>,
        Anup Patel <anup@brainfault.org>
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org,
        linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH RFC] riscv: dts: spacemit: k3: Disable the ACLINT SSWI node
In-Reply-To: <DNCX31CXPHLC.37WA7PGMYW1Q4@pigmoral.tech>
References: <20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com>
 <DNCX31CXPHLC.37WA7PGMYW1Q4@pigmoral.tech>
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
X-Proofpoint-GUID: uP4PAB6FYjIPbDZ3YPmijJM7B5Ze1Qxu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAxOSBTYWx0ZWRfX4ffxbPDqb1gQ
 3QMmNE50Qy/S/QyskGXjuKoWNrFCiQgFHaBVc4vIQBoPbHFwYJ6VE9nmrgm/FOC2BB7YK9GvAeP
 IWh6S1baibN88lfa3d66xSd82PYrl5JNb3oMYeOuA89/RbRyfTRPLpwxsIR1xKuttAAGEwO8ooe
 UcbgBdy7jLUkaTUAH3iBmnynDwXBsx2t5h/uqqZWEsQW1+G+/za/BOR/ZQ2EJRnZaRs4g0vsx5U
 Q5OxhDGuTjKYSMLOrNz0px9E2M3ddYNfFrKKkRWw6fQXxYvqNQaK/jDOen8cm3Ff0fQ5oF4e1Ie
 g0debIAyBWbsMhG/nI6URD1vzmgQlhsJtopQaxH23Q50L8VBMmz80px6juG7i9jgpW4qACoed11
 bmoQkaSU1muz+aD8+fiwGYbdF3FKSL+xVQ53Y6bVqOTGxgK4hGlhchcrt6BZx8qcHWCnMMqWF/L
 u14x+IOS5wzFnaM7O0A==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b14f70a cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=WQPD-fmGAaO2CvKkoM0A:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: uP4PAB6FYjIPbDZ3YPmijJM7B5Ze1Qxu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAxOSBTYWx0ZWRfXyEQjHyhQk36G
 1+ZH2qqalZ5bZjtEHk7K1tCpqckYcEs1Sm0++Rqer3OJwfkNmpj1959zNIthT77egU9ppL0b1/S
 yXNMkV6xQ/rUOooURZ2aCQUJGtzZTD4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060019

Hi Junhui,

On Sat, 05 Dec 2026 23:50:48 +0800, Junhui Liu wrote:
> On Fri Dec 4, 2026 at 5:26 PM CST, Guodong Xu wrote:
>> The K3 has two devices that can deliver IPIs for an S-mode kernel, the
>> IMSIC and the ACLINT SSWI [1], and the kernel uses one of them. The
>> IMSIC node comes first in the device tree, so the IMSIC registers first
>> and provides the IPIs.
>>
>> With the SSWI driver built in (CONFIG_ACLINT_SSWI=y), the SSWI probe
>> then fails on each boot. On a K3 Pico-ITX board:
>>
>> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
>> [    0.000000] irq_aclint_sswi: interrupt-controller@f181c000: register 8 CPUs
>> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
>> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
>
> The initialization failure above seems to be due to both drivers trying to
> register as the IPI provider. I don't think this justifies disabling SSWI.
> If the error messages need addressing, that should be handled on the
> driver side.

Thanks for the review, and for finding the firmware cause.

The error lines are only the symptom. The question is which device
Linux should use for IPIs on K3.

The IMSIC wins only because its node comes first in k3.dtsi: both
nodes have cpu0_intc as their first parent, and of_irq_init() then
takes them in tree order. With the two nodes swapped (same properties,
only the order changed), the SSWI registers first, the IMSIC fails to
initialize, and GPIO, I2C and the UART get no interrupt on my CoM260.

ACLINT SSWI was never ratified, and the IMSIC is the IPI device that
AIA defines, with IPI virtualization. On a SoC that has an IMSIC, I
think Linux should use it, and the DT should say so rather than leave
it to node order.

> [ ... ]
>
> I reproduced your issue with vendor firmware v4.0.6 (built on 2026-08-19).
>
> Looking at the vendor code, the ACLINT was also incorrectly described as a
> CLINT in the firmware's device tree. This caused OpenSBI to mark the SSWI
> register range as M-mode-only, preventing S-mode from accessing it.
>
> The vendor code removed this incorrect CLINT node on 2026-08-28. I tested
> vendor firmware v4.0.7 (built on 2026-09-07), and SSWI worked correctly.
>
> Could you please retest with vendor firmware v4.0.7 or later?

With v4.0.8 and irqchip.riscv_imsic_noipi the SSWI provides the IPIs
on my CoM260 and all 8 CPUs come up:

  irq_aclint_sswi: providing IPIs using ACLINT SSWI
  smp: Brought up 1 node, 8 CPUs

> [ ... ]
>
>> @@ -1495,6 +1495,7 @@ aclint_sswi: interrupt-controller@f181c000 {
>>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
>>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
>>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
>> +			status = "disabled";
>>  		};
>>  	};
>>  };
>
> So, it seems this patch is not needed.

I still think it is needed, for the reason above. Relying on the order
in which the nodes appear in the DT is not a good design.

Anup, Yixun: what do you think?

Guodong
