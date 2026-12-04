Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385430;
	b=hJAqioPNW1JfJPP6/oicVdbDg+dbo3WZdLjuDS21BGp9q8GyOxqk96EvuTZ7rVkUZb2V
	 mT7ULPFWS4USSxoTYIrDtfw0K6tlZl+rT1KRDJ2o8t+HUubrqYdpDotRFh5GxECm24YXH
	 6y6zz/tsXocVd9ialI6J1JVwhFalMHkWOMcnaToz0WhGXcZO9CdmayqE2k37Y8l2WE9lx
	 Fdk5uthDzBTxIZs+5Zmg4doMtQd7+u4hwtXDFYGNqPUlTlS4Z3bNIDXUcfGY7e+RPquk3
	 uXt7U/mbxwqEvpH0M4+NZcYp0qXqZS5U7O4rxCnozabqvA7oho510Yb5pSQsMMYCb7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385430;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=UotlfwNXyvkiWoLmq2h9VyLz9Jp1JsH+paai3/WNlNs=;
	b=MNCvkSAZLSSfyodQHZfKMFC+KxUoN1tWnleUiNYGeaTsIYKQjLwf1g6J1fDNK1S51XIV
	 2iLmUAiUnbdoMRFbrHRCjKbJ3qjmbHxHP8G4znTkeZjuUxOBqod8bd6kf4j/xIKy1m7rm
	 oTSDXFOagoH3jFiFrWTLdWe1OWnS7Fh4CQyrNWSFBYZFlrPbLOvLhC1VdtzkzsMgnIf9o
	 NzJq0Y9zJEn8cikQrAPF8e4Afdw9F16xYse4jWQP05iWj76YCr5HEakGRY9JpoxPKbR9s
	 OMEcp/5RyZ2xCI+aMr6bgJ+JjtdEOmFeg4e0Vkl+OzWxVlO19odDlqCIAeB5kl+YH4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=doSUwTNk;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED61606A330
	for <spacemit@lists.linux.dev>; Fri,  4 Dec 2026 11:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ED61606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=doSUwTNk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796385429;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UotlfwNXyvkiWoLmq2h9VyLz9Jp1JsH+paai3/WNlNs=;
	b=doSUwTNkfl1P93r32/8j/uC/jLQghNVvytOxfJ6FPq0YW5YZAdPvGa4SfnNkNOr2Oii/sG
	jFuyyX6EVvNiWTcWIY4bCl/KRWy9J/WWSLRX51436a3GHhMsPRd5Fj0uL+ltm2l5xNPhnP
	J2Iao9P96ap1c+tin9QH8ZtDpsPXR4Q=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-554-juqjCKU6Mxe9y9prOqCreQ-1; Fri, 4 Dec 2026 11:57:07 +0000
X-MC-Unique: juqjCKU6Mxe9y9prOqCreQ-1
X-Mimecast-MFC-AGG-ID: juqjCKU6Mxe9y9prOqCreQ_1796385426
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4a7c864000eso666260f8f.0
        for <spacemit@lists.linux.dev>; Fri, 04 Dec 2026 03:57:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385426; x=1796990226;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UotlfwNXyvkiWoLmq2h9VyLz9Jp1JsH+paai3/WNlNs=;
        b=o/6q4UJJhetOaL2OH9mjjkgOaMg+MCymM3ZJqFs2S0DZWAs2T3cZTYPSYtsHhMJBkH
         RwTljoMsbglM4UTfi1Om3MMkwULt4lZVqP87sc253PNOpxFge4De/dMxTLmz2sYOMaDu
         chopRUnunPASy/LcmEfPz9cF4PkUeYPP8TJsEfKRPTw4tnP0Cp5EC3YMtSMdLgDRyrNd
         SfmtqnX9Qtnc9r3Rl34jUEMQ/bsU9QIZtzETfaLdZuCTKipaSm6muk9Z8PlABtGJ8fHv
         scnwoU9MNuWDffMZnbvYN1qRyqYDXKwitdf8l2aGhmXJnLDeN3hzHGPvcLVwpoBzKupL
         cGvw==
X-Forwarded-Encrypted: i=1; AL+hErEDLlATb/VqUFfq+U2eZiuycdZ1N+G5IqVUSxQeGjWE0eTWkZ/pzdd/yvFpvrHghm7JxQD/LvxKyQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+cIUo94xZn6mdB9WG9h49ucLixYWordmFQol2/yEzcIkxAlMXr
	WmZzDdAKXgO57OBqHToz7tTt7hoaQ4UfiG8z7eTJJ9j0Z9gc4nVrwCa5p+n/LRDbvqoo/B271eV
	N80zZIXm77TIjKl5RgCLbpQVD/n02rAFg2tHmcAN9Xuan5Km7fgiDGfe/dYvw
X-Gm-Gg: AZFdTZfT9YcgRqMzu7qKw+bZH6n7WLdzXBsggWxCN/8eFUnhG6h5YcitNyia1x9cD/K
	jIyKj3FwtlALddy49+EvXhUmQ67C8AfMTr9DLOZdETv9ZKjhQCaThl2GYneE2IWkPHqor5L2LbD
	2ycDje5dhTwL6+Q4MGTSthAk9NTLQBwk50isrFPDOU45tEa1EXDX+HRdRBmGDBDc5eFvW3GZpms
	wZtf1oJzTSg3q3UAvhL/UGFK3XLr3YdlF5/3YePBfcrXkpAKDsprbB4Pgn9sxaeIRToWSggNIx+
	/sR5UQxdk1+5pN4+fcttgaBmII2wt9UHagzoT/Kzla35nfYb8lkaOqPmwBBpM50VRvYRwbZdTol
	perWbBSY17hbMl+LyS51akRRf91W8mFe6U4bu9lzhbJ7oeAwm3A9QqcuD/oU3VISK8eKTygcwh0
	wWRxVZ0gjJ1U7Jp5raA+f9fbRkhI5x2rKrCCVABRiqwDrun5+vqHgfTTL/EeRXf+2ZJfzmZ0tMz
	aRj7HsDE48SxxF3BHa0wwXScPRxo9OMMizQTghaD2t7zH3IjwtoXhs=
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bbeb913aadmr33515375e9.34.1796385425841;
        Fri, 04 Dec 2026 03:57:05 -0800 (PST)
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bbeb913aadmr33514865e9.34.1796385425471;
        Fri, 04 Dec 2026 03:57:05 -0800 (PST)
Received: from [192.168.1.99] ([67.218.237.198])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm161108385e9.6.2026.12.04.03.57.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:57:05 -0800 (PST)
Message-ID: <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>
Date: Fri, 4 Dec 2026 12:57:02 +0100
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
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc,
 aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261129144250.3212056-1-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: _XDt-wpsglQwTsIHY52Lx1dNoaAQvJNDspA5bsQYXVA_1796385426
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiayu,

On 11/29/26 15:42, Jiayu Du wrote:
> Tested on a SpacemiT K3 COM260 Kit. Both banks returned the same data
> across repeated reads and five unbind/rebind cycles. Reads from the other
> banks returned zeros. With the separate K3 thermal series applied, all
> seven temperature channels resumed reporting after each rebind.

I'm working on SpacemiT K3 enablement on the K3 Pico-ITX and looking into
the SoC thermal sensor support. Your cover letter mentions testing
against "the separate K3 thermal series". I checked the archive, but didn't
find it, so I wanted to ask if it is going to be posted upstream soon?

If there is a public branch or an earlier posting I missed, I'd be happy
to test it on the K3 Pico-ITX alongside this series and provide a
Tested-by. Otherwise, if nobody is actively upstreaming the K3 tsensor
driver yet, I'd like to pick it up and coordinate so we don't duplicate
work.

Thanks,
Iker Pedrosa
