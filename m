Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FDCA606A31F
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 02:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JvB5vtm8;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wVSAAZAK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+CsMCAJoXu6hvRRx83n23/G/ITqANFS+hz/YgNGOiMQ=; b=JvB5vtm8AhQG49kxSEfGVwsMcU
	KaJYS0s1SdTwouNZRpuy+bRDO0TBOZEGBYicidiL1tncuFuswcHJL+x0yRNuEKvZkTRTVD+GNEZF6
	yu8tBlSvExP9PuShcDAXba/ZKOBZal7APsaPGDQDDBOCy30A/yH5rOBViCHvXgiv/ia+4Z7xPf2lh
	c/UIrATWSYla1UegOllWqP4akj5krFLYnnqkVHEF7QJQ+FKY4TRrLfNnkXNgeiGYB2DcsDV6ecZ11
	iOexGfD8Gunydmj4mTxMoYRuA2sfrFzTivmYc2Hku2nc6GdFm5S2NorBCjm7dChnw5Ra5qm2GanXk
	X105Fz/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2L0-000000039Jh-1N0N;
	Sun, 06 Dec 2026 02:50:54 +0000
Received: from mail-yx2-x06.google.com ([2607:f8b0:4864:41::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2Ku-000000039JA-1wBu
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 02:50:49 +0000
Received: by mail-yx2-x06.google.com with SMTP id 00721157ae682-8b4c97d6130so6215967b3.1
        for <kexec@lists.infradead.org>; Sat, 05 Dec 2026 18:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796525447; x=1797130247; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+CsMCAJoXu6hvRRx83n23/G/ITqANFS+hz/YgNGOiMQ=;
        b=wVSAAZAKThRK/2z2Lx163QoorczgNRSlSFB4QIwRTFJaPtLwpjzn+f83/5Zl0ESI2e
         YMsLaP86JZu4t7yiosD9MYBf76xVEIPPr6EYFDxX/oID7Ek4R8PfE1NAnrmmuWuc41uo
         m8ThknXllYFWBUdACA8yRz/UJRXbZxW+TBKoM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525447; x=1797130247;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+CsMCAJoXu6hvRRx83n23/G/ITqANFS+hz/YgNGOiMQ=;
        b=KxGlPUxqmPSzv6xL3U8LP0+VDx2noLSnDPQeZZph79iKnvYukIPVZ4nPxm9l9UsWZf
         UW79LrA10zxP7wiuNt+ErJpXcOIQtOl0cI0dDY/saMwQrY3iA8EmPpKyblDtoBR0IiBV
         p4+z8xJW8IJJixjHyjyZ2EGB1bzkJLWGUlGgPSO0fFK3pz1ov9LunBK6UUJqBPzDd0Xa
         Rg+O3WEl4j/tLwd2eOSiCPJWPN56pE4tzdM15QM6YT3nqSgsb/SIRDe97crtJl0YKOsa
         C9843yY5woutEisV5k3TiXBvj9TyCm0YGQPZiZyHhZJWQWULTkilKg36px0xuJ+pHAb3
         YGGw==
X-Forwarded-Encrypted: i=1; AL+hErGhVjQJYlg3hPRaHbWG/eh6MwpsUZbshMgRu9+aQskikGzS6+vVLeMqC9bwW0QO4E8GREGp9Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uHCN7HCOrbjbwX6qBenl7+0BQprmh+wRdpdaZjixGMDTgKnAQ3v
	QaEamhB4yNOC+6oQ4yMI9ESJYG23ijWznp14RXFNFsZ3nkOapJBzsXIyV6tdQtrYBP8=
X-Gm-Gg: AZFdTZcDyQGL19jqF+KOgOcsIlaFR523qocc9PqnxnqOwvtZCPeYX3URfe/IsBnbib0
	yq9ost7Ol+z2fklIcjXlpnVXaQ6CyNniJdRyy6jew6tbJnyGfFJVYy83KunIQAN2F5+jTeWYOrB
	KvcP83PeDFpCapd5bkHYfx3Yfb3B1YRNMlJnlcVdoVjFUyJM06erbCkxJXEY0cOYVCrGhhgTQOv
	Yi1negpKNy2llpgtyk47loySRw05xE3zTtsLMwLiUBKObYQPs5cO5PFMUN0BhDgHWwV0anQES/P
	y+OqL1IydjdaMjDv93QLGc6TKSlyaKiRtnFHs19BT3a9ucYXySB9CkQ6RZa9hBJQhSI0m9ey+Bz
	e7bRP8zaLOdqfOjOltck77DUl9F+EFwFSLo1RikS4foKobtt824cmO9onjU0P9pcXznWic+e9bc
	aactFN/40ndiY6N00CqAEzQ6qo73/G4iEL1WLMMIWvAfg1j1bVsbO55VeEI4xUilC5fbk18bAdg
	1EPiWYs9IVeoptPVs3sUJtNUgg6anPYU8a6Rf8iSQoOIt7LQ467NpTf/W6VDpSOHPOfz0wO/p/m
	POH55SbW8eqvfjvKcjC/7h71TxHF2gJ758LEMPUa387atsD8ls7pPnqLRo3x+emYaB5vrXI3DjG
	3E24tCNMJFVGWYwf6MktQTvtP7eWuZ7rEEcOzYXRAnGsgLLeWhPKWkYwszsHMoexTdHi2h3bon2
	UmRUELVm/uzhS16HSg8As4BCQpXy/+XItrXmF1zviv9aBNuqRoel+1TX+M1PQCTw0Cf9r3XITFH
	U9Ig+KCBWgJjgjQfYB8bULbZy4HOUe6quCD/pjSTxBu
X-Received: by 2002:a05:690c:3501:b0:8b4:ce75:d141 with SMTP id 00721157ae682-8b660da140fmr24118987b3.57.1796525446770;
        Sat, 05 Dec 2026 18:50:46 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b658c45ff8sm28177227b3.0.2026.12.05.18.50.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:50:45 -0800 (PST)
Date: Sat, 05 Dec 2026 18:50:43 -0800
From: Chris Down <chris@chrisdown.name>
To: Zhu Yanjun <yanjun.zhu@linux.dev>
Cc: Samiullah Khawaja <skhawaja@google.com>,
	Pratyush Yadav <pratyush@kernel.org>, Tarun Sahu <tarunsahu@google.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Alexander Graf <graf@amazon.com>, "Andersen, Tycho" <Tycho.Andersen@amd.com>,
	Anthony Yznaga <anthony.yznaga@oracle.com>,
	Baolu Lu <baolu.lu@linux.intel.com>, David Hildenbrand <david@kernel.org>,
	David Matlack <dmatlack@google.com>, "Heyne, Maximillian" <mheyne@amazon.de>,
	James Gowans <jgowans@amazon.com>, Jason Gunthorpe <jgg@nvidia.com>,
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>,
	Praveen Kumar <kpraveen.lkml@gmail.com>, Sagi Shahar <sagis@google.com>,
	Vipin Sharma <vipinsh@google.com>, Vishal Annapurve <vannapurve@google.com>,
	"Woodhouse, David" <dwmw@amazon.co.uk>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	Jork Loeser <jloeser@linux.microsoft.com>,
	Chenghao Duan <duanchenghao@kylinos.cn>,
	Sourabh Jain <sourabhjain@linux.ibm.com>, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: KHO bootmem without pre-reservation
In-Reply-To: <8015da3a-3f7e-4945-a26b-240df4a960e4@linux.dev>
References: <20261124205808.4097419-1-pasha.tatashin@soleen.com>
	<axB_E-nx98Y57s8q@chrisdown.name>
	<8015da3a-3f7e-4945-a26b-240df4a960e4@linux.dev>
Message-ID: <axTNg2I4HQ0QUmOm@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_185048_522116_AFBD5FD5 
X-CRM114-Status: UNSURE (   9.64  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yanjun,

Zhu Yanjun writes:
>Is the main concern that a large KHO bootmem reservation reduces the
>amount of memory available for unmovable allocations, potentially
>causing allocation failures or memory pressure during normal host operation?
>
>Or are there other concerns, such as memory fragmentation, NUMA
>constraints, or the overall memory footprint?

It's the former. And the hosts are relatively uninteresting, they have one
NUMA node and no real fragmentation to speak of.

In July we rolled out a 7.1-based kernel with KHO on by default. On 64GiB
hosts booted with hugetlb_cma=6G, reserved memory went from about 1.4GiB to
about 30.7GiB, so close to half of the host could only take movable
allocations. Page allocation failure warnings went up several times over,
so as you can imagine we turned it off again quite swiftly.

I looked at a few and found a mix of symptoms. Some have memory stranded in
CMA. Some others are plain exhaustion on hosts deep in swap, which doesn't
prove that KHO alone caused it, but it's significantly elevated on
KHO-enabled hosts. So I can't yet say how much was memory stuck free in CMA
and how much was lost capacity, but it's certainly KHO-adjacent.

>I'm trying to understand whether the issue is primarily the amount of
>physically reserved memory, or rather the restrictions on how that
>memory can be used by the running kernel.

Both really, since the restriction hurts in proportion to the size.
__rmqueue() only prefers CMA for movable allocations when more than half of
the zone's free memory is CMA, and nothing moves them into CMA later, so
unmovable allocations can fail with CMA still free. That's what Tarun's RFC
[0] is about.

As for the size, we previously counted reservations more than once, which
Mike's fixes (thanks!) address. CMA areas are counted too, though, so even
with Mike's fixes hugetlb_cma=1G ends up taking bootmem from 516MiB to
2564MiB on an 8GiB host. I'll post an RFC soon to leave hugetlb_cma out of
the sizing. In my tests that semes to significantly improve things.

Thanks,

Chris

[0]: https://lore.kernel.org/r/9huzfqwent4i.fsf@tarunix.c.googlers.com

