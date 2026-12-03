Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28EC606A32D
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 18:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qXS87AHo;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Oay2QakU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Em/A3cOEbb7Raa99DcGjeG50TBIFBQ0maLFOWAAdYTU=; b=qXS87AHo21wg+7phyvdvQPiAba
	KZlyNz5zumaol/5xzfYrD4jCDmMCboafDhwSppIzwD9/NC3i0LhZ5xKiyfF4QWV0i45iimGmL0+1F
	rMkDN3nUb9NmyKtXVUtqPS8RvogEbbLufw9KCgYob9t68ykYw/RItx3DD/z4xoaoUpfnNhDj4P0YG
	UbEvYIVht3gi1mb9MBeDFa1oNBJjT/4KnsRH5MreAZGXaJnNpW4aDGoz7JLXkiBue7/jkYI5oSRsI
	68EZjvY411WzALN5JAB4gAAdQsIS0xE0dYX2wfAu5HCyHsCaPJbkDREXRI8YLTjKZrz/tC0tuZvbz
	0B3pwiDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBAw-0000000FXpM-2owA;
	Thu, 03 Dec 2026 18:04:58 +0000
Received: from mail-ej1-x648.google.com ([2a00:1450:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBAt-0000000FXoF-1rAu
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 18:04:57 +0000
Received: by mail-ej1-x648.google.com with SMTP id a640c23a62f3a-c508f61e492so9081866b.2
        for <kexec@lists.infradead.org>; Thu, 03 Dec 2026 10:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796321093; x=1796925893; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Em/A3cOEbb7Raa99DcGjeG50TBIFBQ0maLFOWAAdYTU=;
        b=Oay2QakURTU+RLbi4OiX2Ysj+4ga41sxU6HjEosKsCdK0MNw2WOTjQPz5iVgvbRekW
         +IA2atwmVn3uc0h/Y1htbpN64Sl52zdTCERfBVr45mrzAxnCNAf/ZZGGMUzPxGU1LfvR
         gF8YJXTu/43kpkXh0AnSd9L58POuIhCoFkObkNb0QJM3In2Hf8Lk9qXI89h0gdVKDrJy
         /p+uy50y8i/geVUiuaRDGOafn6Gh1+bQ/GhCOTCwT4M9WVLYZpCildybk2UTWHmH6TKn
         G7n/I3qxWvHM8L6IizQHJ0fC9cN9HQ8r1j1tnczOZ9E2l99tGJ2zZoagrQEEjEpVSIBv
         NPSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321093; x=1796925893;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Em/A3cOEbb7Raa99DcGjeG50TBIFBQ0maLFOWAAdYTU=;
        b=zSnQvzkdn7REDCaXfY/GfcGHYZw4LtQrHt3vjEOGp7ufVwv3tFFSbUULeFHb93XB2h
         wJ03IRT69MSj1Z0qvmt8uiKVNlWAdfqwFT4xowBee4iADbAM8IrVk55YcK+zOhWXTunm
         ERKSNtIpy346fiVath3EMKPEMi72DvQdpacg0u6gsVrdNESTuW5vnq04lvvDp3QKBY17
         ec/IpV4rYQVjZgoAl676Y5swUgJ/UQgfCM6T3tqEVN27M3c/M0BXIFGgLxfiMNAwavvk
         bksuT+IRpF6DoOfECyASz+PXwXpovZg+69kwJt2EgT2odlRovGdIOqQ3o1xqQGJiAHay
         35Nw==
X-Forwarded-Encrypted: i=1; AL+hErEgJ/Cx5HKv/aSzGJVVAwwt1BIyers00j1wsdtY35As17iN/adhPB2fHjkWdfnU8zX3o3g27A==@lists.infradead.org
X-Gm-Message-State: APuU4Z9QRUdRT9TYguPou2080DNcbrFsyFlxBeqO8EgM7zOR2nE1XrV/
	PhcF0tqILvAa0wPo5kkJoeeaWE8WDrNJXvLfwPiOVFHLrLBzy6Tew0GWNhUlLzSr3hH09XF+Phe
	Rl+fJC/xcIVOG+EDlGg==
X-Received: from edcf8-n1.prod.google.com ([2002:a05:6402:c888:10b0:6bb:f77e:4636])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:42c8:b0:6ba:9b7c:d897 with SMTP id 4fb4d7f45d1cf-6ba9b7ce6c6mr26663966a12.33.1796321092356;
 Thu, 03 Dec 2026 10:04:52 -0800 (PST)
Date: Thu, 03 Dec 2026 18:04:51 +0000
In-Reply-To: <axB_E-nx98Y57s8q@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261124205808.4097419-1-pasha.tatashin@soleen.com> <axB_E-nx98Y57s8q@chrisdown.name>
Message-ID: <9huzcxrinsu4.fsf@tarunix.c.googlers.com>
Subject: Re: KHO bootmem without pre-reservation (was: Re: [Hypervisor Live
 Update] Notes from November 16, 2026)
From: tarunsahu@google.com
To: Chris Down <chris@chrisdown.name>, Samiullah Khawaja <skhawaja@google.com>, 
	Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Alexander Graf <graf@amazon.com>, "Andersen, Tycho" <Tycho.Andersen@amd.com>, 
	Anthony Yznaga <anthony.yznaga@oracle.com>, Baolu Lu <baolu.lu@linux.intel.com>, 
	David Hildenbrand <david@kernel.org>, David Matlack <dmatlack@google.com>, 
	"Heyne, Maximillian" <mheyne@amazon.de>, James Gowans <jgowans@amazon.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>, Praveen Kumar <kpraveen.lkml@gmail.com>, 
	Sagi Shahar <sagis@google.com>, Vipin Sharma <vipinsh@google.com>, 
	Vishal Annapurve <vannapurve@google.com>, "Woodhouse, David" <dwmw@amazon.co.uk>, 
	Luca Boccassi <luca.boccassi@gmail.com>, Jork Loeser <jloeser@linux.microsoft.com>, 
	Chenghao Duan <duanchenghao@kylinos.cn>, Zhu Yanjun <yanjun.zhu@linux.dev>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, linux-mm@kvack.org, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_100455_501301_9673132A 
X-CRM114-Status: GOOD (  29.48  )
X-Spam-Score: -9.5 (---------)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Chris Down <chris@chrisdown.name> writes:

> Hi Samiullah, Pratyush, Tarun,
>
> At Meta, the size of the bootmem reservation is currently the main thing
> stopping us from enabling KHO more widely, so I'd like to spend some time
> on reducing it. Before I start, I want to make sure that I don't duplicate
> or get in the way of what's already planned or in motion.
>
> Here is my understanding of the situation as it is right now. Please let me
> know if I have anything muddled!
>
> - On 21 Sep [0] there was discussion about dropping the pre-reserved
>   areas and relying on dynamically extended bootmem instead, perhaps with
>   a small bootstrap region. Samiullah wrote up the initial ideas.
> - On 19 Oct [1] there was discussion about the report about CMA pinning,
>   and Tarun's work with David on migrating movable pages into CMA.

I am not sure if CMA migration work will solve the problems with KHO
having large CMA size, but certainly it will improve how kernel manage
memory. I have posted a discussion thread here [1]. I would be keen to
know what problems specificaly you are seeing that stops the KHO from
enabling.

[1]: https://lore.kernel.org/all/9huzfqwent4i.fsf@tarunix.c.googlers.com/


> - Mike's sizing fixes are now in the liveupdate tree, and the notes in
>   this thread say that the bootmem layout is still expected to change.
>
> I have a few questions:
>
> 1. Samiullah, is the design doc public, or could you share it? I couldn't
>    find a link to it on the list. I also saw there's a mention of a Google
>    Doc attached to the calendar invite, but I didn't find a link to that,
>    only to the Meet link itself.
>
> 2. Is anyone working on an implementation at the moment? If not, I'm
>    happy to take this on.
>
> 3. Is the main open problem still how to guarantee that the next kernel
>    can boot when the preserved memory is badly fragmented, or has the
>    thinking moved on since LPC?
>
> 4. Would smaller reductions to the current scheme be welcome in the
>    meantime? I haven't measured anything yet, so please tell me if I'm
>    missing something. :-)
>
> Either way, I can measure on top of Mike's fixes and test with our
> workloads, and I'm glad to pick up whichever pieces are useful.
>
> I'd also like to propose that as a topic for the next call if that sounds
> good? Is that scheduled yet, by the way?
>
> Thanks,
>
> Chris
>
> [0]: https://lore.kernel.org/r/20260925143000.2729890-1-pasha.tatashin@soleen.com
> [1]: https://lore.kernel.org/r/20261025143601.2564170-1-pasha.tatashin@soleen.com

