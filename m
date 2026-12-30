Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626392;
	b=PR9dinfTz7XicNgNYA+0o06Braldm7bA1l27sjyH33APWzA4qX7fV/BlmG3DQCG6CCN+
	 XqTYzZ/9xJrT5U3Qd702k3/t8y/Ib6zlV1WGUwvhZyKGuEnUkG0OuxzJbXXWD47OYuffk
	 2f5Zl3amy1q4N6HOQpfXKQ3pAuH97m77O3EM8pfrl8U0UGATzbbnwBxSTA2yowkUIzpyV
	 JahDSM/3PGTWSJ7c8/CCaKk6g08jVj+2VrLOnl5Ldgi6K4RaHvUmWwU7Nj2yPH1BB/1Uk
	 XnOmwF3PxfasHVO5cEPyIgxLT8BWlwNH4Ct6mVBvKb48OtYyMPZhxnIwYpKvpm36chg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626392;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=CQH9sYtID7IDTKdPmUwJBwwc9QVcg75RbVM6Df2uQM0=;
	b=HvVWg/JQaxJZjgKwvtuNQEybNDvVHr1rX1TFBPQxOrmAAyPkrlZrHQtxhjR8ySkdU2ap
	 Q9dipxY3dj1GcaSASqpMU0lcSvslYBhggxWAbeNPUYMynb9OIkEUmGHYDREFbgLs29msv
	 qY/SbVrZkyJhDc2OSzGQKwu0iCXCXJoMT9Sm4HGBsI0eNaoSTvt00sGW2fVreu9cN7Nmb
	 6d/4nYuSRXaVFogms5komoo3XmMyFddaMjt3mxwC+LX3BuBJ7JonxFOTJKPvqyrnjoXr+
	 3tiJvTktR7j9tutq9riaTDJiteem8j8L7ViEc6ACUJCEA4xz7BbeUOel1Gt+JoKBMGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IkjKdAvq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A16606A695
	for <spacemit@lists.linux.dev>; Wed, 30 Dec 2026 10:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32A16606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IkjKdAvq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798626391;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CQH9sYtID7IDTKdPmUwJBwwc9QVcg75RbVM6Df2uQM0=;
	b=IkjKdAvq8dmNiNOI+6xOqk8GGhM3zE07BwE7YPtRBSPYFKiForcSeuGzP+0phFA2azrn7+
	RoHDxvA1bxeTOQaEFNGW/TZKhpXXYEfFtXs6GdCzI2Z6n7NQtzREl8rziUbep+/Y9stei2
	vQPehdLnrn2ghWljZONJcVI3tXpRvP8=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-107-dXuApQ_CO8qiTMs0dZ6ZAg-1; Wed, 30 Dec 2026 10:26:29 +0000
X-MC-Unique: dXuApQ_CO8qiTMs0dZ6ZAg-1
X-Mimecast-MFC-AGG-ID: dXuApQ_CO8qiTMs0dZ6ZAg_1798626388
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c56c70ef9b8so679112466b.2
        for <spacemit@lists.linux.dev>; Wed, 30 Dec 2026 02:26:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626388; x=1799231188;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CQH9sYtID7IDTKdPmUwJBwwc9QVcg75RbVM6Df2uQM0=;
        b=kKjfrT0jJ02PCXIkLv0Jr/SgmdaOGMn++fLSr6izbrEYu9XbwNMWVKnDWTzATHDviw
         QW2LZyASCJzLv0R0iTIaZ7o6iXG2ggarWQfJAilrQVFFRIUeLcJdXsmkQiPTmGdHYfF0
         nq0H7HdbBmKSnSrYCaJtlIZ35KAJg1V4leHzTkDhGfZDjztYRAff9cXg+c5xlkVkT6h0
         d9bwbPZD2wWisEmlVko4/NqQtwPPeUfG6zhMDz3HXNigQOGrZAmVeCRp7tA8ntcJUmc5
         WfLDXlHn09FTrw6FK7Yg6+TfHRsYJZVhhLEQfWIsapgcYs4CRdlQEFUtxbBCvfAbTa5s
         f1Xw==
X-Forwarded-Encrypted: i=1; AL+hErFVO0zN4rnUDOfgKK+NsOdCpJzlxEIDGCrdRhKKlKLscqFhSOte0DJXvCfQMvX0JZ8g1wG6Sc2qrg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH8RY9sU6GL5qOJ/Rc3MWsK4fbkV2XVniEYpqsBm/M7Ye0g+Dr8
	5VIPxdNpTPCqrxHESANqvpaaT06Z1il+sROlHbJ92CTmGS6JAUpMvfEShFjk970f2Pz5PH3rvva
	Rdod4s9xymBKozwgxKUESlFnmlhowcKTBFoki5bqyFydFB6lMP0g357AcdsLz
X-Gm-Gg: AZFdTZcV88S+q7RyIpsaE5B+hP6FWwPNvxrmNe19o8JwgHosYLBt/C9LoaRNZXDG+RO
	/tRz7qkjZswg4VIa7RSu6OlJ9c8wE5KFzdx63qFfKxnRYX1HKm1+tLOr5T4JcGFUlLWeYWVQZzy
	3Iviog/HWXKLlRalsHI+VL6X3NuSNivvI235YwdF2y/gVEF0ctdhDERJDvEJbvGYSIsNfHj6pnF
	UF4e4ogy6+diIF8LmG3sep5LAUuH8u7w9pDLc2+bCbGAb+ub2fXo1XBwIkV2Zmij/2arMyZuIvm
	FuWFF1fIdQ+oeBUMCmfoZAHITgcfw+MBlT5cjjMnlEwo6/M2Jj7vPaYBPpH8m5h3Imt5e+lQ5Xo
	vV8YNx5uOxfnHB4esP5m7+jrJ0E2EpEAq7O3pGtYCTjHdHOUzyhpNQe9ZO1I69yIZGWpig4ClWW
	fQhS3+v8pBvSfRNCnFSqQzKqnXZ/Bs1pMaiQbT9lobVcbdDRmQkBo/u0zKADkUXP0NyGfrSHCgh
	gJplbwMtCP3UTBA521k48FMVL+KT7Dkyb6lOPB/hcBBSpuiKbTIFRiE/Reg1ka7wA==
X-Received: by 2002:a17:907:9443:b0:c59:97a2:809f with SMTP id a640c23a62f3a-c59ea5fedf4mr1520384766b.5.1798626388073;
        Wed, 30 Dec 2026 02:26:28 -0800 (PST)
X-Received: by 2002:a17:907:9443:b0:c59:97a2:809f with SMTP id a640c23a62f3a-c59ea5fedf4mr1520382466b.5.1798626387681;
        Wed, 30 Dec 2026 02:26:27 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a44039dsm992021966b.10.2026.12.30.02.26.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 02:26:27 -0800 (PST)
Message-ID: <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
Date: Wed, 30 Dec 2026 11:26:24 +0100
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
To: Inochi Amaoto <inochiama@gmail.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Junzhong Pan <junzhong.pan@spacemit.com>,
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
 <azLf3PPkPsRtY9p5@inochi.infowork>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <azLf3PPkPsRtY9p5@inochi.infowork>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: lOT3p6H5tHgsLryA5VouMq3FSS0Z2U7neSyAvBYi-8A_1798626388
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 28/12/26 23:17, Inochi Amaoto wrote:
>> +static const struct phy_ops k3_usb3_porta_phy_ops = {
>> +	.init		= k3_usb3_phy_init,
>> +	.exit		= k3_usb3_phy_exit,
>> +	.power_on	= k3_usb3_phy_power_on,
>> +	.power_off	= k3_usb3_phy_power_off,
>> +	.owner		= THIS_MODULE,
>> +};
>> +
> 
> Shall we use k3_pcie_phy_ops in phy-k3-common.c?
> 
> IIRC the type C phy and the normal phy share the same backend

Hi Inochi,

The backend register init sequence is indeed shared—this driver calls
k3_usb3phy_init_port() on both register copies.

The phy_ops themselves cannot be reused directly, though. The common ops
operate on a lane group (one mapped base with lane offsets inside the same
region), whereas Port A has two independent register regions (two reg
entries 0x10000 apart, 0x200 long each). Additionally, the common ops only
implement .init, while Port A also needs .exit and .power_on/.power_off
to manage the power-down override and the LFPS RX filter via registers
the combo driver never touches.

Because of that, the driver keeps its own ops wrapping the shared init
sequence.

-- 
Best regards,
Iker Pedrosa
