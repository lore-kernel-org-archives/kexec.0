Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB97D606A31A
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 07:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pI1y5R4x;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oD/78ifK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8GGy5SmN4wuFFeGKU7VzSNgflJJc8MM0qwy5Eaj0AWQ=; b=pI1y5R4xCAsZnB
	PM3rzbUbAAqSxya8eDtSvTafUmK0JZJ3Fl4XKyW3dx9ghpmme+L6P9Sfz9oPhMCkt8WKBQI0dR3oE
	suuBKvoBIeVxQAwarglNyOyJnOw80a6zfuWQVcTbG1oj227myFolXrdph/AT93p6S3qdpvr8E2+cM
	+bYAaocxZ5nXqFQHf8O/t0xX5mSQ6CMqv4P+r8NWE5u+aQIryfTah2qay/7Xn2iyCVFN3EPLkNajL
	aOoOfZLLxPGbVY/4nUYGLT6D+b3gHawvXmOeMHkmpz1qtW0BFno//S2czFUkvHQ0zj1b/I089maFt
	fkP2NqOKswUVCCuVRCrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvMu-0000000HZk9-2KCg;
	Fri, 11 Dec 2026 07:48:40 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvMr-0000000HZjP-1HNu
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 07:48:38 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4a32576da88so292245f8f.3
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 23:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975315; x=1797580115; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GGy5SmN4wuFFeGKU7VzSNgflJJc8MM0qwy5Eaj0AWQ=;
        b=oD/78ifKyZu9CmQmzZoTcuvh+i8X8R3HbMErBBC23AndYxeUiD1EFDEP6kS/aQoFN0
         OmYjpit+4Vm9FbheD4LlqI0aZH87IdODNtwaNowRYfx0vUTD0zkSygO17WGhpIhjpohA
         eicHnSq+ZKgbf8mmOCXLIlAwthxKHg/IGAti3Z3atcbpWNxX92wVcYRV+xBfkT7vHnPE
         Ue7oJFvWRfpBLF5G4rmFnvgxQfH/GIzjMP7JOu75gzK9zmbgCUZOmANqdcPkM2fjlWCS
         TzgxoyKWhH9dEhzTAtRYa1Fbrp8x2NAU1mjgRTMttz3G6U3Op62N/INCJJloHzEgWzXf
         Fj5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975315; x=1797580115;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8GGy5SmN4wuFFeGKU7VzSNgflJJc8MM0qwy5Eaj0AWQ=;
        b=SaUTu2TWs2FWmfwQNTn68LP7eei/cGkDZWaJW3CMY11WaG9/GIMLb2kKcOTSa7ZJ2W
         bk/NcQpVCrOIeJgUhH+lPXX2jZfizQb97gbyAEwEYHT6behEFsZaUgS+u35mYdA1J74W
         +4WDzTEoSK/5rr57lJVa6iID2UyIV7ieT1WCgy9WbTWVpGFji9kiYo2eKxOtiHkEgAU9
         nngiyz6QlnWSctAWaOUg2fOG2rnQSkHMDAS6nGelLjJN5FHA0mlMclmKcZZD52AntDUn
         4sX+U1CpxKCfsvOrnwMncuEYgpdIONPKc4JQY6nBj1FkxakdqfJOhorWKqLOeZ4d6Nil
         9aeA==
X-Forwarded-Encrypted: i=1; AL+hErHCTfHb6l/J17wU/2yMXMuhN1lgUfJyex99TA9Q20RiZCerfONfSbVmOpw53dIKkhDbuY3oiw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/Kf3BeyJxOlCe4LDAnBZfESY1dgAWuB7vaGgYM32Jg3ltlAkl7
	xQRnaPU+j6cf0i1PRvpplWTn9VYJNw4+RZPnVU9ReEvzcqJuj+qPLIDx
X-Gm-Gg: AZFdTZd6tdKS5wZH4diYAfNW4aXnJLNVBSXh7VkemJoFHTM/8On/Bqpv7ljbPbBPnmR
	BZiUouKErkPkyZlb5PTIeLIef26yt92/jWVx1V+RetndZRs2thhX9nAh/WfE4lBH3ilMzPZBt+M
	guANPoNoz31hoxDEhZZuA43Asec5bUXlqLWNH1JpzV4yAL336V+WUQcIPZr9Sdb8AE0bHrYpF8K
	NziAEaTqXpTgCrq9x8ONACdwmk/2K/J3vUsoXSeXXtb/VnHO29OazxtZjzWG2o6fDTSNVelGwCD
	FQmm13J8+6o97Lj8dGKZE6Nd9opW1A/qmAuO1bCmtsunRG2u0qfBk7GZQmF63XK09KJ3IODkutM
	b7x3Uuhm8FG98myH0/MMF9xQs25zljpfx6Ds6+fx5NOysnmnLiaq5k4TjrbMcQgIuG3C2CDzJGj
	/bOvTR4O1dUo3xsWMQZSvVOowyoaS+zK/oDB81mmO6XWCNVtfuPeH5mhW7YW+9TS00tmB9X+4Gu
	Jue/X0J2YcQSw7/3S9mX30+vGGBue8lk4swLOUi8ZAcD0cpNS9QQwkKufSzkBLV5P0ld8kmdvDd
	e5e5VJnNVwn7V9hqmUWtyixF23y2n2dDvKgb41LeX3ObDqBfhHZnn3bw8YLDuBK/R+symS06Ihc
	YyA==
X-Received: by 2002:a05:600c:3ba0:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc279f8cfdmr38071865e9.7.1796975315147;
        Thu, 10 Dec 2026 23:48:35 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7836f4sm29089795e9.8.2026.12.10.23.48.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:48:34 -0800 (PST)
Message-ID: <688ed3f1-f752-4f08-94cd-44d65927ef2d@gmail.com>
Date: Fri, 11 Dec 2026 08:48:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] memblock: keep KHO preserved memory out of free range
 walks
To: Chris Down <chris@chrisdown.name>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Suseendran Bhaskaran <suseendranb@google.com>,
 Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <tatashin@kernel.org>,
 Mukesh Pilaniya <mpilaniy@redhat.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
References: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_234837_365067_A946D859 
X-CRM114-Status: GOOD (  15.56  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 6:18 AM, Chris Down wrote:
> After a KHO kexec, the memory that the previous kernel preserved isn't
> reserved in memblock until kho_memory_init(). Until then memblock only
> allocates MEMBLOCK_KHO_NOPRSRV memory. for_each_free_mem_range() and co
> are not constrained to that however, so code walking free memory also
> gets this listed.
> 
> This happens for example in cma_declare_contiguous_multi(), which
> Suseendran found [0]. When the hugetlb_cma area doesn't fit in one
> range, the fallback can build it on top of preserved memory, and the
> pages are then handed out as HugeTLB or movable pages. For example with
> a 2G reservation and test_kho's test ranges:
> 
>     hugetlb_cma: reserve 2048 MiB, up to 2048 MiB per node
>     cma: Reserved 2048 MiB in 2 ranges
>     hugetlb_cma: reserved 2048 MiB on node 0
>     [...]
>     WARNING: kernel/liveupdate/kexec_handover.c:529 at kho_restore_page+0x137/0x150, CPU#0: swapper/0/1
>     test_kho: KHO restore failed
> 
> early_memtest() is another such case, and with memtest= it writes its
> patterns over the preserved memory before any of it has been restored.
> 
> Let's try to fix this more systemically than previous patches by having
> both iterators only walk what memblock considers allocatable.
> 
> Note that calc_nr_kernel_pages() is an exception since it needs the
> whole list of ranges, otherwise the hash tables will come out too small.
> 
> With this applied the reservation above correctly fails (because the
> fallback no longer finds 2G free), and test_kho restores its data.
> 
> Link: https://lore.kernel.org/r/20261202001946.1226273-2-suseendranb@google.com [0]
> Fixes: d59f43b57480 ("memblock: add support for scratch memory")
> Signed-off-by: Chris Down <chris@chrisdown.name>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

