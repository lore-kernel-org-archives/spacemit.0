Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624889;
	b=Q6BhL3ef2IWjWsU6oBiQPCnNnJ457faf7S2x3FQYXBq3N4Uq+oI6SYc0WKjzuzioEXuS
	 dcBK/AVm3zOVVCZ7GzEXbVW4JRFazqZZnlDP4TZjFAvwdDTu2e3WfSSdLmvpSf2OmU3wk
	 mKvCbK4P+wRGcvacZERgTWaGUXyVSu3i3Br3/E1wWTC/ELY2cnHCvGgBFyxUuSQqN036c
	 MEchIpcJJ6ZdkFRFjDXOkzQtMtrw8Y6EX7m2l5LEhQqe0QzLXtS+NNeuKCS9XR4yrKhug
	 HUocBYht/ne2v/03G7mp2PxW+JYGNVzmssj7+nAg7deWse47MIpbLvt8BjCr4mgdmsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624889;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=aurpnZkr7hU6WfhcQ6YR4FtekMumULSZItT7lYGKG8E=;
	b=2Hxq0JZe0uZoIKTNQjrDho1ui5JGsh5C+Bib9+5o71hVrxGKRTI8fYNfrCyKHZQTlnT8
	 E55QLU0N8KVOdBeZPrwAhf3XaaPTUPWCbHV6inFSx8wquZc+9V9ZiHful8gP9gtVFseWb
	 8HRDYwFDmvc2YAyf778FtiHu4EytZCr0vnLOEW0dTOvLgt8gk+XFiFj/jk7SkdIKuXGZW
	 +mpolHVqONneXXbyZdookOd4uwPjWF61rlXn1P/DvI67d2/m8hqfLOuDQbWg04EFD0Voy
	 8IA6FsMaawa7fh9MovRQWUZG+m9yUaWcY09msTqLcKLMmLCnsl4A5QVeq4HAGQFeYiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LkypJvsb;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE04606A683
	for <spacemit@lists.linux.dev>; Wed, 30 Dec 2026 10:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDE04606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LkypJvsb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798624887;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aurpnZkr7hU6WfhcQ6YR4FtekMumULSZItT7lYGKG8E=;
	b=LkypJvsbR+4b+EqWoE2FhxCg4Q1dDDsCqvrvqNu5CVFkLNTU3HklcQJgxgiuFbRPBtcjdz
	00Pn62T3dDNQSRp5nGxDVNe11nqYyburrILvHpHBcOjjhRy7UMCdxNuiwOBj1Axix6kINv
	gmkstzv8o7jgZ2vU9cY/UWSq48o4sq4=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-652-wMRzwRzSPiSE3Y-lHQTQFw-1; Wed, 30 Dec 2026 10:01:25 +0000
X-MC-Unique: wMRzwRzSPiSE3Y-lHQTQFw-1
X-Mimecast-MFC-AGG-ID: wMRzwRzSPiSE3Y-lHQTQFw_1798624885
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a204f135ffso40502145e9.1
        for <spacemit@lists.linux.dev>; Wed, 30 Dec 2026 02:01:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624884; x=1799229684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aurpnZkr7hU6WfhcQ6YR4FtekMumULSZItT7lYGKG8E=;
        b=yMvGsl7C9JQSWCW4kLboQjO56JcFBwib1wquQy3SiKTVUCsYpsBzLX3eDqeFxlI12h
         lgzTxtgKqfIPv3PLBj4vkhAu15vpaMbNhiziHislDV1f/vv8ClP/nVbd533lHR6X7wH0
         F74n89KO3+MuyXQh2DDWm/G09GwsqVcKnlNgYKH+Ya7p/x9flqgqWrN7g4PQ5ztmyd1K
         wvce2nEoYzwT5Z8vaFoJy6ogyUg8kLhdcsJPj3NqMny1+lCwgg10eAydYMzxdHDmLAyR
         ktwsxlYZISTsIQGDIbYT42fN9oFchGEPRSjYEZWHYLxe7Sg7zIvEtsIHhtUeGtaJm7qV
         5ayw==
X-Forwarded-Encrypted: i=1; AL+hErHa+3WYXTx5IF+tJUn98hUscpAQ8Vq1YwEM+Yfj0t5yE1p1sY7uFVhiXNO01shExWOYsRyPFcim/g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHmUI0DMsb6a6otlH22Kqit8WO7kFXdZGyekOshSeZUK5tbL3t7
	SzmsboEXy+BLETA5lKDQq8FcpgoWI2AL8dIWMYDtEVgCyulAQ8q7bqpdWDRPD3m89VMPA7aOiNf
	3+Np46nKMbHh7nFeN1CNC+8yK15IDRd0hN6P6pvXWdyYaYdfRr96+Zn4ghUzh
X-Gm-Gg: AZFdTZfv5gbOvUdf8/mwhfNlIiW3XjUH3yebOBnUJltGVVWMQFh9HywjNWQ3C6kRYog
	xx3sYTdpHKfVmPGYopkE+hrk+7DpVyzjj0+8WZUu5c2i3TsikoGw9PFmSww8hMKmfZyyIyL6g2Z
	FxX4t5BucKY6Kp74xcd0LYM8E61VdqMXjpN4lvKNDO8h/aIcZ+XvmCOFtDDnHvo3ll9bUoZ2WET
	oQCCi8z1vXDhZuo+nmD8zj3hDE1W4lZW65qHKuZgIbRuJoAkdGb8TzYpDFOiuCjInTutXj1MAmG
	qUTlbD4mEMmO1Yp7USLgWZTsdEaZH9bO1AJIRbuxMi9b0fbogkC2KZLUZAC/1OV64bST9dPEQ42
	gW03Vpe9hcmtGu7cbYubP9gd5McgVLtCjhip7WsuKZPyKfxy+Cjbaf/ltE5Z9a9DnU+ScD5DA48
	MYaeHtxOPJ9D5Fnn/Zhdjr/kTMuMH9X1/jvkRZRijrf3WQEc1meGEh+I1L2dZUPBs/az7BU54BW
	8wvHIvKvUpFXogwunM9PtZVHt4ZXPcN8BC9gtX6dkyb93KGkRvZ3/v0/aEp7gkMbA==
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr405100355e9.4.1798624884555;
        Wed, 30 Dec 2026 02:01:24 -0800 (PST)
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr405099805e9.4.1798624884153;
        Wed, 30 Dec 2026 02:01:24 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm618246305e9.2.2026.12.30.02.01.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 02:01:23 -0800 (PST)
Message-ID: <096bc191-dbab-4085-93bd-80d9229db336@redhat.com>
Date: Wed, 30 Dec 2026 11:01:21 +0100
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
Subject: Re: [PATCH 1/5] dt-bindings: phy: add spacemit,k3-usb3-phy binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Inochi Amaoto <inochiama@gmail.com>, Junzhong Pan
 <junzhong.pan@spacemit.com>, Chunyan Zhang
 <chunyan.zhang@linux.spacemit.com>, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-1-afedf9d632da@redhat.com>
 <20261229-curvy-fervent-quail-bded4a@quoll>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261229-curvy-fervent-quail-bded4a@quoll>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: QgDY41LqkMWFZZMkhUULrOiZMrW-tG7Kdi-1OXDEoYM_1798624885
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/12/26 10:19, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 03:23:12PM +0100, Iker Pedrosa wrote:
>> +  ports:
>> +    $ref: /schemas/graph.yaml#/properties/ports
>> +    maxItems: 1
> 
> You cannot redefine core properties.
> 
>> +  pinctrl-0: true
>> +
>> +  pinctrl-names: true
> 
> Drop both, why do you need them here?

Ack, both points are addressed in my tree. I'll send v2 in the first
week of January.

-- 
Best regards,
Iker Pedrosa
