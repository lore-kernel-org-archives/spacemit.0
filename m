Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440859;
	b=a2t+0pqeWpbNLoU2aP/WBsvZis2mZArfkCIsruqMefH+5Sxoa9XAvpaov3KgJuoUn9XB
	 nEF3bZTyADu/JqBHOal4HJDrceidyhP7PhI6B4ZNgdQ+Qt8BmYAeqm2OQ+VwRYKGUwOXx
	 KwDcRS+9R9SxIQeWpfCnxy2+0oqEU3XlHmJQyrHWB2+AVHus3rI8TDa2y07f+mc2nHM5/
	 mcSn4FSd41GDXHlAgpt4zyCBPQumvqXqMzvPOAg4iV1v3YhpKhlqQfn1eYSjg2SsLU3Ha
	 QJIRIKdI9Fw4zkTN3aeZhiN/84P9EgHNqze/EFLd00V4xH9FSnIZBpsKLGAsp895hWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WpAZC5+gTj80EkuTgjhflnh99ll6lZXbbbvpaIHfBWU=;
	b=hxvqbDHIIwB9FHOmnHcu36WH8dFPZ8Q6obRp2qneCRTjNsVftWIq4k3Y7hBblzxmsK0O
	 Y302WtruJS0o9F9WWraPMwjR3eC/Llxg0dZvHFrVoOGnIwxUq9Ynnw+SORTfveDiNy5V5
	 LtsAocqgh2YTO3fJzKfbmROD8iPtyLXtDPdPIHAuHLsq0OqdiWxfHIm7mIItuxg5IiivX
	 vUoaDoiKrqb5Yt8B/dk2nWrcNRv3tn17yWw3969nKTwk2EOY8gOsZx6JKFnlk6Aw1J9WN
	 FdjP6JVupyFBHp2IO3kTczz5h+f7dBoYl0d84Fh+DQwOiu4cY7SfjdwVVos0K7ZqivQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kLJhOWu2;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA75606A324
	for <spacemit@lists.linux.dev>; Wed, 16 Dec 2026 17:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA75606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kLJhOWu2
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3395816eec.1
        for <spacemit@lists.linux.dev>; Wed, 16 Dec 2026 09:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440858; x=1798045658; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WpAZC5+gTj80EkuTgjhflnh99ll6lZXbbbvpaIHfBWU=;
        b=kLJhOWu21RpyXQ2wF8uu6G0h8DvAgrIt1tcEnE/mLk+3+OzD8X5cjkAm3Q7FsiQef7
         QNlxHnfLRCmqXAuc1gse3VjfeV90yjnBfcTILSSDvB+pbUTaXIzXr3f79Y1cbPcWhMJe
         DqIhC9Dp6uAQ7Lh0MIJ0wXXRF9G0EdVbR5wEFQRHtgvAf2AtoN8hIXdKnNptbDRhDC4/
         Rzfe8IFYBsURBqQSGq+agHpU1fO/2I7bozosFcm/HlCn618KeWRvJd8XlQvTqHtCxzCS
         jo5En7ScgABxuCDmxvQ8VMTZj8Zj8l4043g9JdFKou7UMjq6fY5tuAuD5F9hvbohIFj7
         VRUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440858; x=1798045658;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpAZC5+gTj80EkuTgjhflnh99ll6lZXbbbvpaIHfBWU=;
        b=rgWcs0BlCwNVQOysIvm3BId0sx++m7EyLvS8IHNWNCRudemycerSZeqrd4wc+X0Yuo
         A78RMcra+p+Pc2yk7Fw/8r3AtPYg9VLPvhSu4txxXRIROBNUQh4+KcbFCVJOd+VuTRUM
         UhF3Y6JyuclAVlQPuoWWy6cCmLnFTsskzpGmk0znpXCCX31VAqCHqX8tmVHHZywJz2v8
         1RSMjg+DXBZvrLWksHXpBgxaAc9D8cZyhLN2T83tt2J6JXsj3K7Bp6Qc4ygB/URwYX8G
         58zFRrwQ3uTZ0bAgy3EodkTy7KzFoK65qnZmic5aizrCYY5hOTOb32pHgfQTDvYLalKJ
         VAkw==
X-Forwarded-Encrypted: i=1; AL+hErFiltq43lFb32hfm8Z0ecTLDQl4Fm3HaWOzy7KPOv5IBo+ZPUOr4qHW15SG1hFPx9TXXqOPeTTenA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHFnT8b1AB3SEfuhcO0qpbzh45I0lC0lR+xMLsOt7LFO2CFXVPL
	78uyEfHsnCRSuDLUKksOJmb6BVR/L1uRaP7Ttr+YuWytGul85h1TZRsA
X-Gm-Gg: AZFdTZebbrA0gJqnWI6nxvjlCSC5cRsUecfZ0vbvQdVVrwk1Yz8JCHvIC7lNOTKhbP1
	7RO4kzVCQvza1qQwC1IggD41SNccGMsbmzPS2oQfAftUDN8/KU68BbM+Hsss9Be3EuCou9rXzt/
	IUJnTD3fjvm2PqQUoVtYn8YD372PXuI0yIbfObooXD4zBGQ9ETvYwT7xTsTj2ppqxQh5uzhpd7p
	iTobv1bHslxVr4noXhQ/SLH5gNYi4MgxvdvhtmCC6PJj9w480xpxybvmvrEruBr1O3WF1ryOuKY
	edV5qerQ8MNxs62znl6aU+8ZMj0csc1VM31EsjkhsDA0qImVfhhy3Ae1MCiH+rRe8Rg9yS2ifrB
	B1+VBk8c1O4O7e5AVLW18rPoiUnBw+pXifGlqMRx3BaprbBOqqf4Jjm0MDP7Czk67ePP+tJSc4S
	1BAFBzGLgz7DABSgvm7fqDV8HuDOYKM4bs0Bbut4d76E5KwMpcJhyooJMFR6qu1udstflCzt1j+
	19f+eAbXn4lSy+qkLWRd9UOpOFY7jsEGuUMVnrIgGB8S7KxLR4IuNzrfDr/Xagd56qzaNnuB4RM
	6XJ2B89OD5KYayCOub9/c7NDizU4b+F8o3VXiQ5dbNjqAOo=
X-Received: by 2002:a05:7300:4350:b0:387:465a:8e77 with SMTP id 5a478bee46e88-38a542d72b3mr4312811eec.16.1797440858389;
        Wed, 16 Dec 2026 09:07:38 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm14235554eec.10.2026.12.16.09.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:07:37 -0800 (PST)
Date: Thu, 17 Dec 2026 01:07:19 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature
 monitoring
Message-ID: <47hrezcwfcucnqbpn5vkvqmqt4tuyqodrpiiwyxjmelv7qrmje@bmzw6uq3fr44>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-4-duge1256@gmail.com>
 <01e113f5-0746-4818-bd43-733d6f1486b5@redhat.com>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <01e113f5-0746-4818-bd43-733d6f1486b5@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:59:09PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +		thermal: thermal@d4018000 {
> > +			compatible = "spacemit,k3-tsensor";
> > +			reg = <0x0 0xd4018000 0x0 0x100>;
> > +			interrupt-parent = <&saplic>;
> > +			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
> > +			clocks = <&syscon_apbc CLK_APBC_TSEN>,
> > +				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
> > +			clock-names = "core", "bus";
> 
> Cosmetic: the binding lists "interrupts" after the clocks, whereas the
> dtsi places it before them. Aligning the property order would make
> review easier.

Thanks for spotting this. I've moved "interrupts" before "clocks"
in the binding, including the required list and the example, to
match k3.dtsi.

Best regards,
Jiayu Du

> 
> -- 
> Best regards,
> Iker Pedrosa
