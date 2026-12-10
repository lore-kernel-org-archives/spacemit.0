Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910846;
	b=TwcJkDs4tZt3617UZ3GUDaHL8Q21yI4xbvZ1iG3sdDO+mrxICPBPjk7iY9ByKnYsvpyc
	 mpdMnR2Tk5EtSYM93FMfXBE0K9YlrDMQH99+0LRtkiPf+6+M8gAdx7DdOO9+nsfsOo0WC
	 0M6UC9oUQJ1trs3dcscKzlk5dWQAixLIJ8Flx3aKlMITPYeiyQ0DA8Tr4Bl1jqGhFBsTq
	 t4+KJdSXMmCbBrPYwx+7cop2styWkS3+LLsG6YWQQhh2IYc7rnw+gXCGukn2ck/Fc+NLl
	 kHHfsz1Soe2By+wlnH5bV+4jMaiWvpT1lCJs6R4CtzU2te/eWTmIUsqT/JZWVaIwsug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910846;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=Uu2RK/XE1EcIQxtCrGAnJx5Vjx0K3/GREHFHTbNNphA=;
	b=oMDHGM/FBImc084bvSb4rn6gQ3VnokYVIfYdbl3Qd1+9qYPsCtpgdQ70lKAFRhChpwnA
	 jXe5/V3zYxWB4f3Xwj3OrZ37VMqJICpQ26OJJt77eW/li/frGDCN608KJou7CfOm004j9
	 e0rhkTgsUraE/1QrPA9rfyQqWIyV+XpzB8kjPw0IRNICbDwDvz6whlUzRZwOqkc1YJcHL
	 p3RJ/Z4ZJTnKVCHTTMGCkIwJiTYTePjxsI8sRwRIvWLEwLopp3oosHr0BFBbx1Smow0sM
	 XBhT64ZbBmWld/Ab6KTKyR+RIrBM4ovJjTBO9G2E0JJMNAJe10jKhPtsldaw/hsGgMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Z5B/AnhC";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707C5606A31A
	for <spacemit@lists.linux.dev>; Thu, 10 Dec 2026 13:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 707C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z5B/AnhC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796910844;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Uu2RK/XE1EcIQxtCrGAnJx5Vjx0K3/GREHFHTbNNphA=;
	b=Z5B/AnhC1sDaofjTirB9KQGktmRQ/upy6HpeqkVUtM/5Z2Qc+NjH5NV3Je/PV63qIu7bUT
	EL7znrk79OQ93rMZWddqsZgPP93ODvEICe1Kxc5w2YW6kGV8iuSrBbbU3Y2k8pfFh9gJYF
	dOqa6aKrFmOuM2sTXule7y3TCVN41Jc=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-76-CWA2SBn8O_K2pC08Rog_DQ-1; Thu, 10 Dec 2026 13:54:03 +0000
X-MC-Unique: CWA2SBn8O_K2pC08Rog_DQ-1
X-Mimecast-MFC-AGG-ID: CWA2SBn8O_K2pC08Rog_DQ_1796910842
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4d9d71cae48so1781865f8f.2
        for <spacemit@lists.linux.dev>; Thu, 10 Dec 2026 05:54:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910842; x=1797515642;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uu2RK/XE1EcIQxtCrGAnJx5Vjx0K3/GREHFHTbNNphA=;
        b=XOhPCcafQbiXc6WWp3S+uVeCKsGj94UIMS3t7izWDD9BQESSAWOmChYGDC7lwH3B13
         jXOeE3YQs9A1llKZzvhbTumiJZSLxQqvmvGb6rXIWEb4bG+UgtsjudoAglOhAeod4GIP
         XyVxu+WZcjr/zRb1TsYzuhaaTN//ZmSmmD40LdSdkXXvdr1zy4ICe/2rnVTpUzuCNo4k
         ulecETde3IruZYB1TwtIjCCKPk95KKTLj3guEa7NhY6Evih1DTq0I+Om85TXAeD6fXMm
         TgmC1sobzKJSLd0R8FjtRw1VgPyo5twEUneMADxAUuknrvpRXU+mp0AgVB9PI6EUUw2p
         kKpQ==
X-Forwarded-Encrypted: i=1; AL+hErGTkwEqm1vUee0Hvs7euCq5Q6Uviqp5yzxMVBsIG+RhoTkaMr3B6oQR15+dsmxE5Ndv7j+ChtJSSA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHVG2nuFTpwGEBfoDpbdluxtfDCsFVvWLpP7qAzqUdhqlUe3grv
	en8pWuoNjAGYlunwDFGYEyGkF9KC5X4H3VtPh5a2BmGxWyBm3+KGXudRXuc71adjyTy6exEQPOA
	uUuWOgyU91yP748QED3DeoGg5W4Ds9ps90koxkCP7pqcKlQm7JH1zsk7oqAUw
X-Gm-Gg: AZFdTZfMHkLKUnzIsPf0Z9BISwbMwHmlT/OgWnHeCxXPjw8aqhK54bQ+q+ee13hrEvJ
	IkeLWw8+SN3piuPrLM8WS6c33RbQ+ayFi1GJsZizuR3WN4Tphtaghg/DkzXbAcRVnmOxC8mAVFg
	wt7q7z0bCsE2SjSDI37ahiafOs/chqReQXCaKVmv0+ne3RUku7drRxLC89ylXEHfXfcml3TpOsL
	PC1hE/isCcHAZfigROFQwDKy6FvqErVRpznk2Fbh6I6Nk3rieqb/UQ4LUKwvRv9u8GaMb7zW4BQ
	Fh0Ujl0Q3jIfKsGEl7po6Ga5/GCV+hXs1miLOsN4F74GtuhbjIpQetXcPHVUhGq+tZDzqwQ/Gze
	XLqqHIJ7zI6Fx8xlIDNg7ap+IMcf00GspIFXVRWAXZWl7cRzz92R6855mQmMC9uqJ/j4yNs0hhp
	D20L60AKRwyucseJNADFwNDWsYpcwZaI9Mds3371AVLm1eQhd815AOeEg3s7zkwSobD3yEZ0k/g
	ShL6NuR1gmUYQfOSeiKtHt3w3VKnvJJmZPBxG4C5F7XTsYOGp0xk28=
X-Received: by 2002:a05:6000:2798:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e04b7820a1mr7638212f8f.27.1796910841778;
        Thu, 10 Dec 2026 05:54:01 -0800 (PST)
X-Received: by 2002:a05:6000:2798:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e04b7820a1mr7638166f8f.27.1796910841308;
        Thu, 10 Dec 2026 05:54:01 -0800 (PST)
Received: from [192.168.1.10] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm8121938f8f.15.2026.12.10.05.54.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:54:00 -0800 (PST)
Message-ID: <c4c8e7bc-e682-409d-a041-f2a491feb340@redhat.com>
Date: Thu, 10 Dec 2026 14:53:59 +0100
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
Subject: Re: [PATCH v4 2/3] nvmem: Add read-only SpacemiT K3 eFuse support
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc,
 aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-3-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261129144250.3212056-3-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: kJENkbIeGojLp7nxBAVZBPvAaz4vOFX_BSHOdLEyYNA_1796910842
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/11/26 15:42, Jiayu Du wrote:
> Add read-only NVMEM access to bank 0 and bank 7 of the SpacemiT K3 eFuse
> controller. These banks contain temperature calibration parameters and
> other configuration data.
> 
> Banks 1 and 2 contain the root key and SSK. Keep them outside the
> readable NVMEM ranges.

Tested on a SpacemiT K3 Pico-ITX.

The board is an early (likely preproduction) unit and both exposed banks
read back as all zeroes, including the temperature trim cells, consistent
with the uncalibrated early-silicon reports. The readout is identical after
an unbind/rebind cycle.

Tested-by: Iker Pedrosa <ipedrosa@redhat.com> # SpacemiT K3 Pico-ITX
Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa
