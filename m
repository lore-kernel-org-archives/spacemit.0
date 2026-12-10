Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911054;
	b=QYcvYZbbpFtq9tM9MH6ddO4SogVkNFjpFAgUygVmQaqWva97TJhos/vrVkcO9B4mS8ra
	 kCe2c5/FEQf3lBf4urHpJciTVFAe4tEZfaI2Di1r/a7DaCXgTTEt4DAyJLdXTOlgNwF0g
	 0bG+9/0N1nIQSX0d6x3FnKER2P3DGMp2sJCV8+rG1D+fN/bpwN+wl84CSfCS1Ax2gqhwD
	 tMGKNrMVYMKdGqcNt+7Y3cHBma+ni2ZcAj98GRHJc3FLICExO1KElu0mLIM4+j4S0CTKx
	 U60JfNtSOCrXQivZ3iavN/qtGxtNefaHBo6cMsbiO20SjbmOHe2fPuWcY8Z/34u3rDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911054;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=r9w4Ng00kyIUhTxLMIT1CZx4DTTy6SpT7ODFfNIkgaE=;
	b=bOymyxPLemYp5+vMAgV5XTmx9VU+Oc9/13OLkkhAsglarD8hl9/EF/TOHOBmRf1jB84o
	 w9hvslY3elBJvnDBmzK8UzjbqCbhTogAt52InzzZOX++Ig49FaVEYgufdq4b4l+5ZLHX7
	 RxodlXftJL57zOfbRfeDdfMes1u7si+bcMO83mdwfWivDtjse9tf8rthXPUt2Rr3UiUQt
	 75uBfqiq0jCOG2TlMTSsn1Dih/i3rbZqwkfFhzn7eCBQ+gEFiPmfFc1ZG9aDFvdiDOuDt
	 cp93dJPab+5GbI8RI9hJXvFpYerHEIJxbN5dPO4CakEULyytE6FtVvH0Mjb3I8G34Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K7n6G+Dg;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B7B606A31D
	for <spacemit@lists.linux.dev>; Thu, 10 Dec 2026 13:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0B7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K7n6G+Dg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796911052;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r9w4Ng00kyIUhTxLMIT1CZx4DTTy6SpT7ODFfNIkgaE=;
	b=K7n6G+Dgixjps3C07bgRLRjaqTrPtux9sbRCkwdOUrSnI2dlokKBbEfHJzsC3wM7ETrYqO
	CU/wKGC3UEEYLHq99pNKzHgxQQRTqwnz0qLk5za3AVP3mtRIU4Zl6vyqABvKVBcCuAZPWQ
	IE00BOphYenruz0QBrwGuqAXF9+0keg=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-532-0kZ93A5pObesFijaZ6RXzg-1; Thu, 10 Dec 2026 13:57:31 +0000
X-MC-Unique: 0kZ93A5pObesFijaZ6RXzg-1
X-Mimecast-MFC-AGG-ID: 0kZ93A5pObesFijaZ6RXzg_1796911050
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e0ef019a4so1458279f8f.3
        for <spacemit@lists.linux.dev>; Thu, 10 Dec 2026 05:57:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911050; x=1797515850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9w4Ng00kyIUhTxLMIT1CZx4DTTy6SpT7ODFfNIkgaE=;
        b=k1QeN0EeDBznGsQ2HE1OAuGL5w4ci4Yyv48ose2IaGowYewkkSfjugGoSYQCWVCCP2
         N2UCwa+Zvbmn8/bW0oa0NPJYbnFD3J8oMn3lvyBhm8VwD/olPpxnyt9xKZ69FhooS6Df
         talCdSKNsXnek30uLQ3Rr/9O8VQgDTZSSya9JaoDGSudQ0BWuPkbk1SHi7UTQqEoQEUC
         6VFMm2yvpUixcTzpSF1ZrDTfaw+rS3Vzu8hi2HWFP+WMYh9hwnhFuZyNdeExuOSQXNOQ
         UFuH/UWYopZ09p9VV0cneeIcf0RryU3V1li3mNBfOJczX4YARog/+HilK8HYQI9N+HwA
         Z9Xw==
X-Forwarded-Encrypted: i=1; AL+hErE1nbz4E+q/cEdFPGBDCv2Q+ePmv1N5nmrj6X9HLZZIsW0pJwjqq462kToBIAKleKpss+nWsv9CDQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEkC0iB1EsKf/aZCdvglweDHY6oC7t2v4v13cDNBtPoU+0Y7IvJ
	EtroPcgO7t04792u0lGW81HUderw1gCsqIWrz0AxngymREO1TqPrD5A2SHZftfN30/jiJGTAGwL
	AchykjbBd0RZUrX1cEpOHMySC8K3UiGAA/k23mYf1kCWjQd5bAFmEfH4+9TMA
X-Gm-Gg: AZFdTZfyC8V4sXlAKxHwY437hbI+5hC08r0ab/zQpy+Cnjpuo58xSrX17KEK/beYwb5
	J4BLaCsMa+ln64enQXmZO/QMjpZXUcF//V9Z48CYBwUBSeD0A7YLQX5jprvK3WMA0ZTp4Rb6Bap
	K8wM8MKvrkC+TNG+sHGP+A0kFoIF/wczfavZEFMVbWGZC9s8xIN0K+P+Iv0LjU8aA5OCwJLuwIw
	BAnbjIiP2JXInnzvdExRYi5j9hW58ksrbFp4Jt6zH6YU9MqYPgHqquELp7OXhFvu2nOc05IhF6M
	eBIydcsWONJkLBtfh2muYtBU0Msnbj9HrtEjbJZMUlzGVA7VlLUPys4OtUEI7JFb3QlGV2aXh++
	oQf/wXQGSY1KXRQvRo3Z0/9jAU4YbsABEm5a3FgnnpSIzvHWnDqwCR3qmZytlBEd2LIKsJoCpf5
	69BBPR5aBq50rF73/8t4TSuq5ZSPi5NQ29/eIbr83dxVldAH0ZydMB1j1FDvnxU3kbRFR2WU6F+
	bpypG663NisnrQ/skjlVkYBBpWF9g134HvCX+i2jLouLLfFQzRZh8U=
X-Received: by 2002:a05:6000:607:b0:4de:fe2:1cc2 with SMTP id ffacd0b85a97d-4e04b4a2861mr11199946f8f.54.1796911050205;
        Thu, 10 Dec 2026 05:57:30 -0800 (PST)
X-Received: by 2002:a05:6000:607:b0:4de:fe2:1cc2 with SMTP id ffacd0b85a97d-4e04b4a2861mr11199907f8f.54.1796911049786;
        Thu, 10 Dec 2026 05:57:29 -0800 (PST)
Received: from [192.168.1.10] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm12917322f8f.48.2026.12.10.05.57.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:57:29 -0800 (PST)
Message-ID: <8bba5fc6-3f69-4a31-9cf5-b08ec9bdd35c@redhat.com>
Date: Thu, 10 Dec 2026 14:57:28 +0100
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
Subject: Re: [PATCH v4 3/3] riscv: dts: spacemit: Add K3 eFuse and temperature
 trim cells
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc,
 aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-4-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261129144250.3212056-4-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: VMFALR-biKUEbDtVAOHJBiiVqVkpNINFUB2TYAXcowk_1796911050
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/11/26 15:42, Jiayu Du wrote:
> Add the K3 eFuse controller and NVMEM cells for the temperature
> calibration data in bank 0 and bank 7.
Tested-by: Iker Pedrosa <ipedrosa@redhat.com> # SpacemiT K3 Pico-ITX
Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa
