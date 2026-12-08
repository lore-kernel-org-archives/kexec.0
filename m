Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC1B606A31D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 21:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IXQB1+78;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fZTxPpe4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jvvYOjAecnOMmGFIWaC/b2pJj2HtWF5Tri4OvfybwKg=; b=IXQB1+78626UfOIasC74PNS/nT
	FlnuwuFQbF6fEp7N5nD0UgeC/3XQkfV3MFPuS6ZDneJy2k1yMEUYLTvAM6ADbu8aVCbsZl+n+jtx4
	lai03n1gBN8/eGeSqeqSEbkGsAy0GW0eiRLta1YhZq6lztpBJs5yGXMybBMpG5UOLxNvOTXO3CBIE
	jBh7I6U/zq3MJxEZezbI8QMhYKL4BxfXA3TAAABHbzpC7heguNZSgPoqQUqIMvR9OBI50neO8Lg27
	ZtG5gCbpVvtuDx/x0o9VguDL5OKdQmJm1g1hVZXHB6lUZeN2as1PQsND/L1Gn4KeswSGEX9Yy4bGA
	Mkd9v5iA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2Tj-0000000AN6a-2O6z;
	Tue, 08 Dec 2026 21:12:03 +0000
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2Sg-0000000AMlV-2wVU
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 21:11:22 +0000
Received: by mail-yw1-x112c.google.com with SMTP id 00721157ae682-8b724a664ebso2953457b3.2
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 13:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796764257; x=1797369057; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jvvYOjAecnOMmGFIWaC/b2pJj2HtWF5Tri4OvfybwKg=;
        b=fZTxPpe4HcmsTUUFUPGUiWUNcn97OeKx4zKiEapSCYEtKAMfRyRId20NFfZUj6WOvE
         37kH477CECn2g45Mq5+WtzY43xa2yJ2SquNgi2R108mR8g9rGyNbs6NwZ6laMhOvHXt5
         3/mus091GnPS0TlQkhEuFD0OeKZqfyFPuRwJk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764257; x=1797369057;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvvYOjAecnOMmGFIWaC/b2pJj2HtWF5Tri4OvfybwKg=;
        b=A7cu2Hjhsh4QV5c/c+YG4tx6VEecsmNSKaBbY+8YHwNCYhBZutjDFGA9qnxTMU7/RS
         07NCNWFrlPebkHoW3MFzZ4qgO9Ef238NFJbZnD6IFXV+ePbpw0BENVZTGYd/xLs/21oP
         as2wCe3Ax+00YMMTZ0zPnbatGnEa2fJCKAx3U9IcJzfyLn78n6lTlfR8zgS4SYy6KmyR
         uJsDT3N7jw1PP7FpfH5idO+vl0o5Tg48TQJUpBy2ZTibFoZoE8hIZjAIG8UXor/Nqxr5
         gnGtCGYMqMUbn0KRzjUFPsVy0Tu4+IhBUWRj3R/h5AMkN3ktO2vM06voZTQQip8S7tni
         ijAg==
X-Forwarded-Encrypted: i=1; AL+hErEi59aC2YrPHV/1R7ZJxl9OekLxzzoUxH0MMhEg0o93eVKHjH7Y5cFvnxEBjAZJIfywCfLcGg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFj/H1sdpz2P/qlBJzZtdWcnt5ztfC1mjqL99bzEriunBpGH96M
	P20rvrrkr4WTIk0n5suvnNlFGcVmC0DIr8tzoB2Fb0mPSLdTdWv2f/c/BxnimgVX8uM=
X-Gm-Gg: AZFdTZdXXzza8chERFVQxE/oUTRg0O0/RW9lrx9sTOe8jwtU3ldP4OdO8RWNGx/0Xi4
	gMM1JSFzXjFeE+k9h7TnoramN+ct9IWNgmuxImAgfirm0yuCl6dNaq2V8yPgvIeRZe6Q1VM8sKU
	QoKuyYNNd7MkKZ1xv7jy1n+XNifR3SfY5ucd0+7G1+jVnEGbQh+g/ZlP80bqSpw2wgFoxA94RkX
	L77qOBVkrdjKRxhUg1OaZ+pFZcQCd0MOrjRBgylwqBekqNPpgmgi57hyZqcG8mmXRQgcZbThJSV
	TVPd2prbIo5VDQnyICSnYhB1u9Wo3ksscpXmHwve56PghdLo3Nr0YzZG9gFlIsc9BESTfZ9uogi
	bvb7DMniDovEV7qo9+/WTePxeDnBPkuGL5z7jrEUOz9l2zkSwqyS6fNxVubvXiPkDlC7mLN/kxZ
	e0V4g+D9CJ5n3Jg1AnFSZ53PCWukDbPx176Fiaj7QE7hc4Yo5SPY6zG8ddGfTGGys+NjAd3eANu
	FwVNTq7unrXsSEDxezfBzPHBMc98VecNL2hVeFr/IOWTeMX0CeHnE5lK0sGoyI9PgRdiwHCF3Rf
	k1szAm3ZBU8veQ0KVaev6q5QVownN6Kuqr/RrdblGCs6c/U5f82saXDXFA3yQshmrAx7a5TKXic
	MYunDK2dKPIV4Oo2ZLURa4X/zyeUbiFHEf8IIAjUp2msKwKp56oe911r8iCdUm5NHCekR6MD7oK
	RooAYdMLH0ZOUsb4NtzTIChxg6vc7f35SWu1Mp+aSYYB/N25bGxMeHFv0ydWbLvHa7XX81E5XQz
	sHppoLbOcu/CndPHVMnbyS8zzHlpY0++GmyQwAY
X-Received: by 2002:a05:690c:6611:b0:8b3:b5f1:89b4 with SMTP id 00721157ae682-8b735aa01e7mr2066527b3.28.1796764257406;
        Tue, 08 Dec 2026 13:10:57 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366aeadasm1228927b3.26.2026.12.08.13.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:10:56 -0800 (PST)
Date: Tue, 08 Dec 2026 16:10:53 -0500
From: Chris Down <chris@chrisdown.name>
To: Muchun Song <muchun.song@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 kexec@lists.infradead.org, Oscar Salvador <osalvador@suse.de>,
 Frank van der Linden <fvdl@google.com>, Tarun Sahu <tarunsahu@google.com>,
 Samiullah Khawaja <skhawaja@google.com>,
 Suseendran Bhaskaran <suseendranb@google.com>,
 Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com
Subject: Re: [RFC PATCH 2/3] memblock: add memblock_phys_alloc_hugetlb()
In-Reply-To: <DBD5CFB8-41E7-447E-998D-87C0A71BF70D@linux.dev>
References: <cover.1796592593.git.chris@chrisdown.name>
 <34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
 <sashiko-outbox-255195@kernel.org> <axd2FNBrnj0e2zS3@chrisdown.name>
 <DBD5CFB8-41E7-447E-998D-87C0A71BF70D@linux.dev>
Message-ID: <axhyXXPZeneAOmjR@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_131100_763083_3C1A1CE3 
X-CRM114-Status: UNSURE (   8.55  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Muchun Song writes:
>Of course, I'm not entirely familiar with the KHO; I'm just sharing a piece
>of information based on what I know. The arm64 platform supports a 32M
>gigantic page. Because arm64 supports contiguous bits. I'm not sure if Sashiko
>is talking about the issue in this kind of scenario.

I am also not 100% familiar here, so I definitely appreciate the pointers
:-)

From my read with 4K pages CONT_PMD gives 32M gigantic pages, but the
hugetlb_cma area isn't aligned to those. arch_hugetlb_cma_order() on arm64
returns PUD order whenever pud_sect_supported(), which is just PAGE_SIZE ==
SZ_4K.

So then with 4K pages the area is reserved with 1G alignment and the 32M
pages are simply allocated from inside it later. And in that case the
retries only happen for that reservation, so they still step by 1G.

With 16K and 64K pages it uses CONT_PMD order instead, but there that's 1G
and 16G.

I would definitely appreciate hearing from anyone if I am off base here!

