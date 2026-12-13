Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184553;
	b=RcPs6LlU4CDrjBvuC1Vsb49ypynh4xeCOBB1nntV2xCzrCWM9F9LLWCJz0pJ/f0tWqAB
	 QjF3m10JDNaKvlcy/37NRVnVtz5kY5gmz4Q4zDbM08Bxp++z6R+NWR0M0WAMyOVv7L7rh
	 HA256pl03qpQnYVZ+hJ7XgdPvbhTZf0BdXQH+5SVf58k4mcCUfu78J1EU4MlypAUYCICI
	 bkFihOO1vWTa9l7c6J9LUN5MR+tZSMk+kUBaA7qUXAy3eapQzdDEQKE+zM5wLruY1phBr
	 65RtKTko2rlB0JnZ6vzJjgq218Cq6XHkZzjhS3O0QPAWg1rAScqvHCSZdhvhvzHP5HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184553;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
	b=ZxHhbMwZNiSJH8pHPvWuzF56a0+ZlK+NnidMfTjDSR7NIn3z6OLjqeuzdtf7RB61zgGA
	 gPUlGYt+Zie6jJBoRF5AXUoSYHq7zPbwlcm/RTU2JzHGf0ZoTNTKWUi6LJ/XMwzsXOaJT
	 9EOcmPbbkhEvYYa8W+zUAAoip6tF9wzL3Du0U75CwNflvf/ldP97SCQZQdh6492pSBm1L
	 LGwE7tMbvKcwM/RtXHWivgQd6261n9EdlkqHkP2zJjoW5oRspCrPt6pQyT6GqJc23pzWK
	 ds7B6TlnxqiKHWBA0Xa8WSd/TQM1rzFZHv8WjSRAwWs0R43eVp+nUvXm/7hJ+6kQ1nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fWMGK80P;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552BB606A329
	for <spacemit@lists.linux.dev>; Sun, 13 Dec 2026 17:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552BB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fWMGK80P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797184551;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
	b=fWMGK80P6A/43vDAU3tT1VsN4D6ggoY8djAHOGyWXMjGjlQhDu3AfpIAdw12e229foPboy
	RY6TMHm5Fkf9VrroBVw25Yck+lRxpCntufxK9HWK69NpZzt0OMmjymHapMhcrziy/41t2e
	HYUWYvgWnOm3EiKV3V1UlnNqYXhI1WY=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-644-eUYbJ_7HMCKv-V48oehjug-1; Sun, 13 Dec 2026 17:55:49 +0000
X-MC-Unique: eUYbJ_7HMCKv-V48oehjug-1
X-Mimecast-MFC-AGG-ID: eUYbJ_7HMCKv-V48oehjug_1797184548
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so19843565e9.0
        for <spacemit@lists.linux.dev>; Sun, 13 Dec 2026 09:55:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184548; x=1797789348;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
        b=BB5kGWaiJObv6mLl1qerWM2RNNxYDg4iKY5F1bRHCPVqfT/2Besmd8TsnSww7huuP5
         nhznIVH4AiPJBHftNxrTZRou/ht5zCD3mlr7pWFK0EgX72hpL5UFlditnmfcL1w5nBdX
         /5V454lpaX7r+KHbzoQG5H87q5hDE1MohY/TfVDzWDbxn4NpxxBJU2nK6ANB5uXtrLjb
         0wTnBKZandBBV0u3pinRm7TJ8iooTpSt+BV+6+pZgBwB/n4cHIBaqrTXScKVkssqIhd1
         imaBxEXverIa9/0UNRr56vg/drOarLHbkPkRt/VGNBLgDDVMXA3sS3adpVFMTdVjWeLC
         hltA==
X-Forwarded-Encrypted: i=1; AL+hErFc0disu2BAtTusAqcV/3V4/IArFIIXTl6oMl0N7YQhyyqyxZ1IzOVm6u/OiXsmoDPBSRkdg6qSXQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z870Bf+1QDj6mrVHFIPoI+RbT2utX+L/IFMI2+XicqL7/4fvjoA
	V6fPvs3J2kQe3g4OCv3LfdxhtyR24rTtZbODL7LzFSDdp2QfXemFtBEyCTFr9HZxPnMNwjBMsbH
	0JIlj042CGyqHGGC4e6jsB4xG3mya4jx+iAl3IxphoT9Uoh8ta1DRpH68Cs5c
X-Gm-Gg: AZFdTZfriMSZS9tonHPJl7skjPl2yTV9TJVfC2CVHPSSWg9wpbQemF/O9IY6TmpUeCp
	QuxrstXvgOjE28/xUpXS7/E/ejHoe5FGPbSrUtRRwywTigTnWxhPwR74MKmWVHU2xiMBnPHH70T
	ErJsLYr3T/Drk8rKHLdn04XNAOIFC1kh1e8WT1e682YNRJZziVWe770QkJ9ss6GJZvDZBVH5jHS
	OyD1tt9/KCgd65cAg9Xk+hmgPaitG8RFK7Z1PI5snOY2R7juMF4jIqH0WOBdqqmsZcq5m7WeIMB
	iNfSAIAZUTBIc383YG6o1ICHT+W4B0j6FM6W5Yjpj8OoL+E5C3HX7TnHp9b7l3zeMvkjTS/obZP
	gN31oLO64H585k9U3+KW6WCL2Ob2dy+k6maw/OoJ43+CHZ1JMq8kthUGXU8daGAtCAqV6yFXfpK
	Icc/dYgE+p1rui6lAhm9wDwZ5e5y1/Yra5Ye2Nmlj15UQm+CsO/XzE1VwDxXX7jJc+dvCOTbh/u
	pmufSlkhjWPCNMB9UPo2OooGcAkHtIT7HF8nYqwTm8bWV8sQmUd1Uc=
X-Received: by 2002:a05:600c:6383:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bc368cc017mr74978345e9.35.1797184548309;
        Sun, 13 Dec 2026 09:55:48 -0800 (PST)
X-Received: by 2002:a05:600c:6383:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bc368cc017mr74978255e9.35.1797184548035;
        Sun, 13 Dec 2026 09:55:48 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm214723255e9.1.2026.12.13.09.55.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:55:47 -0800 (PST)
Message-ID: <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
Date: Sun, 13 Dec 2026 18:55:45 +0100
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
Subject: Re: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature
 sensor support
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, me@ziyao.cc,
 linux.amoon@gmail.com, shuwei.wu@mailbox.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
 aurelien@aurel32.net, srini@kernel.org
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-3-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-3-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Gr0pjibf2ydDcDWoXCqbj9M_aXE5pQBfXdK4oLGEDvM_1797184548
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 15:23, Jiayu Du wrote:
> +static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
> +{
> +	u32 val;
> +
> +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
> +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);

Writing all-ones to K3_TSENSOR_INT_EN_REG looks a bit ambiguous at first
glance, as it reads like enabling all 32 interrupt sources rather than
masking them.

Could you clarify the intended behaviour of this register, or perhaps
add a brief comment explaining its polarity? If the hardware behaviour
is not fully confirmed yet, it might also be worth checking alongside
CFG bits 25/26 with SpacemiT.

-- 
Best regards,
Iker Pedrosa
