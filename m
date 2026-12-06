Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F91606A322
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 21:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G/ubTmSW;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sGkPD5gF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mAIZlGrt7r6aEp7gVlAEvEWkgMx7AM87xcd1h4khmUY=; b=G/ubTmSWO8cQwPmHRc/S4t2pAS
	oHwUsPYwRTQaAHdYFtM5FjZiTPL87/71YPdqpSK7ea2Co2d5E43XVlQ4sVdRyzBIOBeWdgXKmzQtN
	VJKnpQqcezoK6YB9nfrfQVAAJH9wByu1SBIZnn3bnRLMQfQLqmbGdo1Jpuq9TZMK2dLglymOZ3Awe
	S4wfNbLpJ9fxXznHlQUFu9N7j2qS6geCtqMEiLE2gkKpdCZQHXaK/Fq2EikE32c+v6pwK2onF0eNK
	CePujoAhhOwq68NZkB5fxYqfruGMuCRfOqfCdmmlbadbmBlddgM1h5GHG4E7JQwDuY+0aULxMgPVN
	LvAEjyoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKAI-000000048Vi-3cqy;
	Sun, 06 Dec 2026 21:53:02 +0000
Received: from mail-yx2-x05.google.com ([2607:f8b0:4864:41::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKAF-000000048VN-2ihw
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 21:53:01 +0000
Received: by mail-yx2-x05.google.com with SMTP id 956f58d0204a3-67a3d39e406so1219364d50.1
        for <kexec@lists.infradead.org>; Sun, 06 Dec 2026 13:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796593978; x=1797198778; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mAIZlGrt7r6aEp7gVlAEvEWkgMx7AM87xcd1h4khmUY=;
        b=sGkPD5gFTLZLOdtLkFkwCfdv8QpbfqPFQgsaLsSubspZ0eCMUiDoCimQ6NIFnjAHDV
         eN/N5FNZQStAjYYNYBFxQLfyqcf7HVOLUsVvkWZ/BehQESmOlT+krFfHUrpn5Kjz3VaG
         H+6k+eYguVIK2PxE4KBJullzTa3YxTezsfnv8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593978; x=1797198778;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mAIZlGrt7r6aEp7gVlAEvEWkgMx7AM87xcd1h4khmUY=;
        b=xj+gJqsHPyunJNUpsGQ+u8goIJkzrapUrEQS57W/kaUkFsMvjVUuvktXquQxFDN5zT
         bdAcrCeTFdQGldSQCnnS+neJ11vvVchBQaIFT1tlBHr2wUmPcTrpQ98lVIJ+gkK17PKK
         yfWfJkZkuy6Y54lzgJWjY/QImb6S1UEa8U651gTb6cLzND59yIyQhbWfhoeJIHvMhIzp
         XsKxlLMuEm2nSizBvzNDXMmmcOHRVj+RCzFDSAgFZw23kpAVs/RjIG7rfV14MBdgbP4y
         zt1S4IrEUtzvLJV2lL3PHhH0q1F6knAZSbGMQZ5l2q4x6eA1v9G334YKQu6Aj7YBTO4u
         Gp1Q==
X-Forwarded-Encrypted: i=1; AL+hErECI23XN2P4q6DHqYwpaFzkX/igWvieZ/rS8TiaOMRroQOeBZ0bGdsaBcT6N68gQgvT7gTrlw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEju0c9Ov3VDutFV5/aqc2vtyYoZq3VUY/gNaVavLGAofFtVdTq
	BNIK12Ov6w8WGhhN3gsYG2faX3B1pdZs3qhandcpbrpEOeElfK2hVCKXUwyYbaCQdpk=
X-Gm-Gg: AZFdTZdb7eAN7CeB7VvMnfXC63l6MicG4jsrBmD0H/Ck2uNajJu5fb5e2ELKFT8DCrK
	Yhmol7nSPYoJCVbL9Sreo/ubp1232OHelnwqbkcqVxOOUBeH7mmzjybPMfIlY0LZ4IZI4xxdWhX
	HlbM5sH7KFD3C6o9zRvA4OorazAVWWexcWA6scq9qIQ74zXjl9zd4yvyWkOlRkWetFclgcebiX+
	BpDiPLQEsgc+eBdQihzy6+ITgFLCV7gBY4HkLWExSvhuDNUKvE3hJjuh0SVx9OTLnBkRqvL4FIA
	hsiwBWYRX4wopamW1Pt97CTeP8R11u/gxHu403LAiL5/b/GpkL2kJQesjRMqrKLlO7R5V/MAt9l
	eAaduPY5R5TqkKaDhN/e6QOs9G1wWLdeuvDfhnrlCwlkKJCC3Odi+ObxdfoC8guuBoD7CQquGc5
	ibMzINyqZnlWZpXPR0YaCLy+soyd6fnsLjn0VCaPCYemcKVEp4dCiDky2eXoat5/cnYGlcT2LnT
	+cj4Tt4m6PI+uqAa7RM9Npsndctl9UZNGoFJlZgwyLoYfWkuAaPndvBEIoUOQ+gCAXGf7tWNY/E
	hgB+eUgkBqmyxXS+7CAwCINHQN0i7OzBsvewOJgJL5b4WdzVtfQXoP3lV8bF7lXpzhgVp/v1Ynt
	GeYWj0NjZtemColFxtSFRK2n1GFgHpDlmde/VJ4Ae4vakk+Jqg/BvVrtKphqPrfJJozQ/sPe29j
	/uRpEKV9YOhN5Bhs1iS1dSbjtqiLLUOapXPXFkYlPOUv1+SL6wZTP92d9bfvQg0HK9MS5goePWn
	q2DZbIEok20+wfFw9IAgYM=
X-Received: by 2002:a05:690c:e3ca:b0:8b4:ccfc:e38a with SMTP id 00721157ae682-8b660d50c89mr44423567b3.25.1796593978180;
        Sun, 06 Dec 2026 13:52:58 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d36a34sm36968077b3.11.2026.12.06.13.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:52:56 -0800 (PST)
Date: Sun, 06 Dec 2026 13:52:54 -0800
From: Chris Down <chris@chrisdown.name>
To: tarunsahu@google.com
Cc: Samiullah Khawaja <skhawaja@google.com>,
	Pratyush Yadav <pratyush@kernel.org>,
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
	Chenghao Duan <duanchenghao@kylinos.cn>, Zhu Yanjun <yanjun.zhu@linux.dev>,
	Sourabh Jain <sourabhjain@linux.ibm.com>, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: KHO bootmem without pre-reservation (was: Re: [Hypervisor Live
	Update] Notes from November 16, 2026)
In-Reply-To: <9huzcxrinsu4.fsf@tarunix.c.googlers.com>
References: <20261124205808.4097419-1-pasha.tatashin@soleen.com>
	<axB_E-nx98Y57s8q@chrisdown.name> <9huzcxrinsu4.fsf@tarunix.c.googlers.com>
Message-ID: <axXZNnaCJGSmC4aK@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_135259_737071_1FCD84C7 
X-CRM114-Status: UNSURE (   8.24  )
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

Hi Tarun,

Thanks for getting back!

tarunsahu@google.com writes:
>I am not sure if CMA migration work will solve the problems with KHO
>having large CMA size, but certainly it will improve how kernel manage
>memory. I have posted a discussion thread here [1]. I would be keen to
>know what problems specificaly you are seeing that stops the KHO from
>enabling.

Apologies for replying to these a little out of order :-) This week has
been chaos.

So, I went a little into what we saw in my reply to Yanjun [0], and I've
just posted an RFC to leave hugetlb_cma out of the bootmem sizing [1].

I more or less agree that the migration work wouldn't solve this on its
own, but I think based on what I'm seeing in prod, both are needed.

Fundamentally, even with Mike's fixes and the RFC bootmem is still twice
what the kernel reserves at boot by default, and all of it is MIGRATE_CMA.
A number of the reports I looked at had memory stranded free in CMA and
from my testing it looks like this would still significantly help on hosts
with KHO enabled.

I'll also reply about the rest in your RFC thread.

Thanks!

Chris

[0]: https://lore.kernel.org/r/axTNg2I4HQ0QUmOm@chrisdown.name
[1]: https://lore.kernel.org/r/cover.1796592593.git.chris@chrisdown.name

