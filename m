Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434C8606A31D
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 16:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MVQyv7/P;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dCAb2mZN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AXb/ghFI2yWvRP7suGQo5tFNJtsNvVjHjZ9pkoBk35M=; b=MVQyv7/PoIrFIUitHNm9Mwf+F2
	AiUsJSsfW+FUojwz/Sl+UGR6wLeGAK90zy26Bp6ip7Khj2Ufv1c8YCWAGWJe/dDdsyvn4By7H9qVt
	T3XHWWd+gTsuQ0oB+TVM364erjXVsmLEtiKpCshq+HLqxaZxv0OxqrWngEUV837fiJLsMi+jGmsVY
	/cxvKI4h3mwXZazpDP3hkk5fdPqF2g3Qa4PDxiavb0zqf9FOgaoRxV0WeT9PZI3OBWrpI9oJ7+pYf
	+D5K53xf9+qtBksWI/DaLOm4TeS/kNZoTqEGF9aOprUpNAjPJrGVFTao1DqcHGAxtv2JaWurU1Lzy
	taCGboWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabs9-00000006Wa5-1vIm;
	Mon, 07 Dec 2026 16:47:29 +0000
Received: from mail-ed1-x547.google.com ([2a00:1450:4864:20::547])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabs6-00000006WYe-0JU3
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 16:47:28 +0000
Received: by mail-ed1-x547.google.com with SMTP id 4fb4d7f45d1cf-6babdfe377cso2970537a12.0
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 08:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796662042; x=1797266842; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXb/ghFI2yWvRP7suGQo5tFNJtsNvVjHjZ9pkoBk35M=;
        b=dCAb2mZNno31QEV9xgiAJD32joUoBDQD76krGYMFl/Q698O6lFvu0cc1E+7QqcvAlP
         0CKjad67yAeY/IOJXV0yYKHXDstVYMIsbxdInVuhYSgcqXmamKNAupybnzUnR/pCgMjB
         h8hzSzNgxH1WU9HQPjdfcqdW2aqKwfwQwBNETlYc1tUiQOKpTfEp+Dlm6Ch7XggOVWN7
         1ohXmZ9zYL8/ESjoHhjwVmYrANsBrFTr5vjapgnh8DoTW3bdAkHE9rWMd2n7VHax+BJt
         uLDvjuAL95aUQF80BRj9HeqRYFP8eUKLJZSb88q+Yg3c28o6PfotjwxTJcTfbht+lc5L
         dE+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662042; x=1797266842;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AXb/ghFI2yWvRP7suGQo5tFNJtsNvVjHjZ9pkoBk35M=;
        b=hSVhg8miZ2bqnhiagfvl48uNuU0U1oRmeaNKMM2CuMvygcCSxxtRJO6meRRgrr4tGl
         TAvSKTYT67Usp5JIVxsvOTy63GQiRUh07tQj2LlMcy1PJGwXeoUixHr7WexFqUm6y3tQ
         ffWoFlaeBWJ4RGwOfOwyVInjVBFxWFJoKhnetHU3HGXIx9zQ0lk83Pl3MW4Q/tkk7qDb
         hTSXJJdnTghGNsyAJwKj1ExiE7zAU3QbCofTsCT/5xGCY4L0TwBBQodGf+t3kL9uocSq
         n2WlGKhV0rBubO74yIqRFw4HYjpUaWWfY2cWx8Z92GuixPnYgOPkSARPsuD/2O4nwqAK
         gekw==
X-Forwarded-Encrypted: i=1; AL+hErFGYf40GVk9+RDkKRoFFf0HdKNTqfm5l4vc9NjjI/hiLd27dNNZR1nPmLxxJ4St79P6t8Kfdw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFd39nFJb/gFC/f8gLz4z5xHMgawWkoR+VvU0h1JKnFOU6yz4rU
	qnPozrStwRC5326ZESowYtWNwGHFHqYwmIQXt6q9WwcHhtv77bUqqR3uHueHOzgsH+7LRhi1t83
	RUuDBcmCi0VWtn7CHcg==
X-Received: from edb21.prod.google.com ([2002:a05:6402:2395:b0:6ba:b4a:84b1])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1d4b:b0:6bb:6df:1fc1 with SMTP id 4fb4d7f45d1cf-6bcc192d521mr5752492a12.24.1796662040706;
 Mon, 07 Dec 2026 08:47:20 -0800 (PST)
Date: Mon, 07 Dec 2026 16:47:19 +0000
In-Reply-To: <axXZNnaCJGSmC4aK@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261124205808.4097419-1-pasha.tatashin@soleen.com>
 <axB_E-nx98Y57s8q@chrisdown.name> <9huzcxrinsu4.fsf@tarunix.c.googlers.com> <axXZNnaCJGSmC4aK@chrisdown.name>
Message-ID: <9huzv7559gx4.fsf@tarunix.c.googlers.com>
Subject: Re: KHO bootmem without pre-reservation (was: Re: [Hypervisor Live
 Update] Notes from November 16, 2026)
From: tarunsahu@google.com
To: Chris Down <chris@chrisdown.name>
Cc: Samiullah Khawaja <skhawaja@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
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
X-CRM114-CacheID: sfid-20261207_084726_730607_1FE55152 
X-CRM114-Status: GOOD (  16.12  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Chris Down <chris@chrisdown.name> writes:

> Hi Tarun,
>
> Thanks for getting back!
>
> tarunsahu@google.com writes:
>>I am not sure if CMA migration work will solve the problems with KHO
>>having large CMA size, but certainly it will improve how kernel manage
>>memory. I have posted a discussion thread here [1]. I would be keen to
>>know what problems specificaly you are seeing that stops the KHO from
>>enabling.
>
> Apologies for replying to these a little out of order :-) This week has
> been chaos.
>
> So, I went a little into what we saw in my reply to Yanjun [0], and I've
> just posted an RFC to leave hugetlb_cma out of the bootmem sizing [1].
>
> I more or less agree that the migration work wouldn't solve this on its
> own, but I think based on what I'm seeing in prod, both are needed.

I agree.
>
> Fundamentally, even with Mike's fixes and the RFC bootmem is still twice
> what the kernel reserves at boot by default, and all of it is MIGRATE_CMA.
> A number of the reports I looked at had memory stranded free in CMA and
> from my testing it looks like this would still significantly help on hosts
> with KHO enabled.
>
Yes, Agree, I have also replied to the RFC about how KHO can benefit
with movable pages migration to CMA.

~Tarun

> I'll also reply about the rest in your RFC thread.
>
> Thanks!
>
> Chris
>
> [0]: https://lore.kernel.org/r/axTNg2I4HQ0QUmOm@chrisdown.name
> [1]: https://lore.kernel.org/r/cover.1796592593.git.chris@chrisdown.name

