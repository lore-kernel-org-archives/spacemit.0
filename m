Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639155;
	b=iblCbPO53jmtMz67kJcci42ofhZrKWUMUWKOF0SRj4NfaDglgQEttFy+cOkv+9E9Fzrf
	 xvDAzyVaof8pefpcarxlWNjd+yOoX18nh62Td3a6fNOh5JmhtZlTK7q9nS/GCZdrtokSx
	 rKWnkRCv8n8OWPdl0XD700ArvYaPnILtYHcJG1IsVMMQhk31GMv+AQDJVHjp0zAZ/U8bk
	 aaoYSqivsKopDlahfpYSK0UU+y7lS3A79KaSsGl1L1/81uN1KqJfTmk0InJiouog6Gbmu
	 Mr3wO0vluduJ1LQSxcMjaXCFxyxfY5KIdwrlR9dufg0+4al5rGvvmGbYAhSd1voyUtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639155;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=WwScwc4G3DLRJL5rWez+DwfEw2bXiGmQI/rxUZVeWNw=;
	b=ZmY33bWGWjjNEhT5L177bVMdc0RmWKQ6Ntxq0ols+i2W6vO5HZG7c9I2FFbTQ0Dpcaxa
	 Vpzw4sV2ayfO4uzaj4fcqGjd9kBrpOBc9SlVM32UAk/JqbmfyZ7EaN1oG9YKUVd0wuGsm
	 MmUEn13/8HXMaNeU6DH+9NVg6ztHboJg4JBjpGzC+oh/bTBd833MFvGMh3/ilgTbjFZvu
	 XiS9HEBz8pk+d8RAzpKyjfMkyRV5QqVP2iLwXaBgYA+yu3YNIGym2sb8fjxLLQ/TJjBaE
	 KYVcolfvZfCITYE+kIScfxVVhLDOuLbeGzaAWsSyDZovqmCQur12R9KFPdEM+l2t4eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fyZLb3kv;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25537606A335
	for <spacemit@lists.linux.dev>; Wed, 30 Dec 2026 13:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25537606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fyZLb3kv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798639154;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WwScwc4G3DLRJL5rWez+DwfEw2bXiGmQI/rxUZVeWNw=;
	b=fyZLb3kv1GSVTDyGJMarTwjkj23rI0+do6ATuLxnTu4L2+iNr2t62AbjDbP3Et9FKI1kbj
	P/5CSpbqOgMfmJLQmMWDNQ61ncUZve/M9pckRmQCPTYA5vvykrb6NIOKWPve2XxawrREcy
	CjYvzsiqIx0SXok4kqPWDFm/1QukHkM=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-680-AXTNqkMHMZmvmsp_BBaBcg-1; Wed, 30 Dec 2026 13:59:12 +0000
X-MC-Unique: AXTNqkMHMZmvmsp_BBaBcg-1
X-Mimecast-MFC-AGG-ID: AXTNqkMHMZmvmsp_BBaBcg_1798639151
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4efda21ee5aso5672028f8f.0
        for <spacemit@lists.linux.dev>; Wed, 30 Dec 2026 05:59:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639151; x=1799243951;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WwScwc4G3DLRJL5rWez+DwfEw2bXiGmQI/rxUZVeWNw=;
        b=XWp8KY1SUjnguNOEqPBlfD7nuG9VfY2mbRt//j04IMCHySb4e+EaMEtwY6KYCcsX8i
         bNRkZSdtegdAS1Vkxap0ak7sBLliGiNIxS1rJBs0LEzjtdPBKRU91AbFU0iu51tKE33V
         FwEzoIbQSUjntcD9XDu+A2IQDFQ5/FdexZjVKTVuYQ/Dqb8/NNqssZk7KLKkIdNV4l4G
         QAA6/Xqd+9f68Lo39Svkz4bxXaYO5gTXdXKpx7130PkyFxG89THQqCb+2Qunzz8mCZC7
         f2o0NMSSwLywK+oF47/ILO7gjptDSe5ukX7p4WOdpqVrt2oL1fJjIXdB4BAxBmx+TF12
         8pWQ==
X-Forwarded-Encrypted: i=1; AL+hErGO8IhFSzwg6jXLlQBap2F5hs40lkHYA/GpEHgM/N2qvnPVDe1dXltMSVtFsfZiX8DFFN22zYOJBg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEKABHS/PWnRs2ZCT/1NAJzYZb+rsyEP2QSC9Cr0FGUHGuQ1XHP
	3GKkhLJhMht2lQyCvOVLvT9K5PZ2gSuCicH+yWM7PqCSmo1mfZgBuIJf3YOVK2cjaIWxdxmBlUg
	rolB96HCP89zbQHcvc+eDSjdG6w/oUHB9bDaOfRMyS0emCSvGAs3k35ZD+CAD
X-Gm-Gg: AZFdTZeAjo8+FzCjU7nbamnbVPIP2y/jDhCAEFvUbhBo99RFoTMGX45nEKpnbZlqNxx
	s5eoaGhlcNrlisEQMoqspOOSKoTOcunHJCRPMPziUzGBkcLcNWfWMiyP8YiXG27xFh9Wu1aeZ1g
	YqwtGJgk9uYnuLcpIYhvlbYGswi29uzC44Tz0S2l4DPy4P9eQhw0GozPnSqPFtV5GNATZbjG6AS
	GnED3GufbXxdO2bwh11mi/8EHfMvP0cWCD5P8fvj+UKemQlonjAFyI+iBER4SIgRSkM0CK6WBU6
	fq00nC13T7cZz4TUXhfPAuxu4ANAKVze5l3xntEorAMPUaOMeK40aLlAF5I8LhpT1iKg2mfSyB3
	XWMRJCEFBsB9CJu4F+vSROrWZKjpQZJlV3bK6IjSxpFyT0ad5Llt8lSsKLesQtOOi3fOmB3aTjq
	r9Fa50uPVqkVtoWvuiITA51eLJtWL9lCRHgJxUkBCPM3gPsp4Z1oIk2GNSbCBmVPx9Yb/vMgIpm
	5fJPHwJHvXN4NKBdaHH1IPJaXC767ETXAenB+sQw57rAxZ+2fmzndW/pY5Qce/ZHw==
X-Received: by 2002:a05:6000:290a:b0:4f1:3f54:2c5 with SMTP id ffacd0b85a97d-4f13f54033emr35507580f8f.42.1798639151195;
        Wed, 30 Dec 2026 05:59:11 -0800 (PST)
X-Received: by 2002:a05:6000:290a:b0:4f1:3f54:2c5 with SMTP id ffacd0b85a97d-4f13f54033emr35507563f8f.42.1798639150828;
        Wed, 30 Dec 2026 05:59:10 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm39076457f8f.5.2026.12.30.05.59.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 05:59:10 -0800 (PST)
Message-ID: <08c78320-fef3-45e4-beba-d14cfc104509@redhat.com>
Date: Wed, 30 Dec 2026 14:59:08 +0100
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
 <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
 <azTyEARkeDs4jrC9@inochi.infowork>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <azTyEARkeDs4jrC9@inochi.infowork>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: FSQz2hupkREMIqh0E301zP1dd5g0rBSc_BNQuLm_N4A_1798639151
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 30/12/26 13:02, Inochi Amaoto wrote:
> On Wed, Dec 30, 2026 at 11:26:24AM +0100, Iker Pedrosa wrote:
>> On 28/12/26 23:17, Inochi Amaoto wrote:
>> The phy_ops themselves cannot be reused directly, though. The common ops
>> operate on a lane group (one mapped base with lane offsets inside the same
>> region), whereas Port A has two independent register regions (two reg
>> entries 0x10000 apart, 0x200 long each). 
> 
> IIRC, I have left the room for initing the type-C phy by registering
> two groups. Is that possible for you?

No, that still does not fit the current model. Lane groups hang off one
mapped base plus intra-region offsets, which works for the combo matrix
because its reg covers the entire block, whereas Port A's copies are two
independent reg regions with unrelated address space in between, so here
is no single base to hang offsets from. On top of that, registering two
lane groups exposes two separate PHYs, while dwc3 expects a single
struct phy handle that initializes and powers both orientation copies
together.

>> Additionally, the common ops only
>> implement .init, while Port A also needs .exit and .power_on/.power_off
>> to manage the power-down override and the LFPS RX filter via registers
>> the combo driver never touches.
>>
>> Because of that, the driver keeps its own ops wrapping the shared init
>> sequence.
>>
> 
> Good, this is fine for me. According to my knowledge, the combo phy and
> the type-C phy share the base things, maybe you code can go directly to
> the common ops? So the common thing can also have this feature control.

I'd rather not add .exit/.power_on/.power_off to the common ops. Those
ops also back the combo driver's USB3 lanes, so adding them there would
cause dwc3's power-off path to touch the power-down override (0x18) and
LFPS RX filter on combo matrix lanes that have never been programmed or
tested that way.

Supporting Port A cleanly in phy-k3-common would require extending the
group model to handle multiple independent MMIO regions and opting lanes
into the power/exit register writes, which adds unnecessary risk to the
existing combo driver. Keeping the ops local to phy-k3-usb3.c while
sharing k3_usb3phy_init_port() avoids disturbing Ports B–D.

-- 
Best regards,
Iker Pedrosa
