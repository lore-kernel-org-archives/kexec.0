Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C7760A2604
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 19:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lsdbi4Ln;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=KdOVFQzO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=; b=Lsdbi4LnwKCAvf
	ISmHEMpy8Z/nk14y6IBVfrbPEZXez+0cDM9HAWLphwA22PJ7hnKJ4Jhl8JSaE0K2fMYKQt7/p1mcN
	frzys2VKJy7Mx4UIwPkqvBuCClf80+DFq/P5p6f5OlMn4S8Vv1cpk2l9Pi2fVXsclC/jdPFqOmGQA
	c0IQRD7KDmT+bEqDaDVI5KsYm+mIRCP86jegO/5oNFmZSRcRYCvxhjJzI9O+4/au0O17ZzFfDlRSq
	B6XJAdSEtquGSmAP0cg9JBDTdiRAPSxcK4zQATNpR/iq+KcHETn/sELtzUbJWc3QZ+hWurMQ/uKwp
	Qqd8+9bKCgB6zUk731VQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCDu-0000000FiCT-3dig;
	Thu, 03 Dec 2026 19:12:06 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCDi-0000000Fi78-0Ggh
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 19:11:59 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b4ab53a966so19571a91.0
        for <kexec@lists.infradead.org>; Thu, 03 Dec 2026 11:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796325113; x=1796929913; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
        b=KdOVFQzO6FlIiS6JJw/AcverjqvHah1XO4CDsE4iG7lAsWZCthRKv+00vJig2CNbXB
         0D5SsRWDoyhBDojbClSjlJK/mgCe8vPY641Ihv/r1i/z7rv7zgbr/+7if4OoHm36oc1n
         4TfvyaNtENLf/Ar/7QBxb5dqFq70SrWR65pD4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325113; x=1796929913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
        b=geipz2uJzLXerZnM1taEX6FzJrRTVkEEa6GNgqLISJ0e0JXAtSQPbX/yq9oyOGiwiA
         T6RIiJZtlgUuw9dWm8R5DKgqNWVomHEtxxRthgUTu9MOfHHHJdoKMw7jz9SdDx8S2bgw
         vzIgpdg7JzLwG/22kbXX5idaPiiJypd5R43+qbsQwFc3UkA6DgbQMCqyVewzzZnVOpI4
         URPKpQH5TPXnRZnRlj+ER5pWmeW7PLNrww+iCh9KzGv52YfOXOLLNyhdPtATzpU3Lhla
         oMZIGfRkcBLet/EJx3MOZpK8DdOo1tB9qmD6YfAaWoPXmbQBb3+v3FoSPiLS/2NFKaQh
         umYg==
X-Forwarded-Encrypted: i=1; AL+hErHOaDl0csNAltW77LjV51FeuWtCj9PRVnItRbq9dxENFLb0ji4+rC9jMsQgl9jpaxhS7ZNVvw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9YICed+Up/amMw6xHvENNazGy4qOlvJT5NlH0qytTVwFHmOCis
	o8le+HaoBd/JLLMxTDigwyG0Lk5gP4y+ph748Zvtg6gfwkwp2n0RmZd2QZNUCmbEbg==
X-Gm-Gg: AZFdTZcqU7n6lSG+SVQalSuLrRXOiV2hvmmgiB8I7wmeDA+DG5ZHkUjdI/mTrqJJewm
	2ZJGubol5PghTrN2qWS40QBWLJa25C1bcUiSTDBG2jVRMSrnfb8sGin/LO0eO/WYb8oiff0rM65
	mSgF4/rawRL8p4i8vQE2hHiNCb242/glVsvHLjHojXorfHcLodfipdJRiIjSMNmbVFUXd6YILai
	LMMCHiwy/1F990X6Auhj24W8RtDQLfV4UbUg6W1qUu3/QpF9+sTCJQIao3Bhn+iuPFHtt4zGZxM
	51RbRWi1DkXngwH6/RhofOme3CcQzmQvQ7D4+rMYadPahafFAHNeBm9EZB7vDyjXOTdzPw6MM9c
	iyBImtJXYPDgTVqDumli9MA6YLObJUx4HAwMsgc+Ur4GclRKzXLWexrZ3tXLXwG4uxGZEnDriDz
	zhlbiHp2gVRYlQGmNxtmrqtAAzHKGuPit1wN4nQ63aQWQfog5mYi07Tw3QJ5rP0GjhPX3zT4u5j
	GB3AskuCmcMM+aZeTIzP4xTFye390GSiHYcZ+DZATq6ZAKDuiK5OPufSGsfXCZcPMqyWc6AQnoq
	LojdF+6tTcfLW5afaBcxHErcwG+blwvvvVo/abAGUBhfJZ1SLONt7G47MNjOSeZozYA2PA==
X-Received: by 2002:a17:90b:1b02:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b5ce2acb97mr3990474a91.5.1796325112897;
        Thu, 03 Dec 2026 11:11:52 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5ddc732b1sm92256a91.16.2026.12.03.11.11.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:11:52 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Marco Elver <elver@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chia-I Wu <olvaffe@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Ian Rickards <ian.rickards@arm.com>,
	Jann Horn <jannh@google.com>,
	Jeff Vander Stoep <jeffv@google.com>,
	Jeff Xu <jeffxu@google.com>,
	Kees Cook <kees@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Will Deacon <will@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com,
	linux-arm-kernel@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	kexec@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu,  3 Dec 2026 11:11:48 -0800
Message-ID: <20261203191148.331955-1-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org> <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org> <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_111157_936239_0B598A6E 
X-CRM114-Status: GOOD (  14.29  )
X-Spam-Score: -2.3 (--)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 12:55:53PM -0600, Andrey Ryabinin wrote:
> Jeff Xu <jeffxu@chromium.org> writes:
>
> > /*
> >  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
> >  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
> >  * free. These pages are meant for userspace data (e.g. anonymous and page
> >  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
> >  * and tagging every granule on allocation and free is expensive.
>
> I think the comment should say that pages which user space
> can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
> is what guarantees it for these allocations.

Makes sense. How does this updated comment look for v3?

/*
 * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
 * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
 * free. Pages that userspace can map with PROT_MTE (such as anonymous,
 * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
 * otherwise userspace tags will mismatch page->flags and cause KASAN false
 * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
 * allocations. Skipping tagging also avoids expensive per-granule MTE
 * tagging on large userspace buffers (e.g. DMA-BUF and GPU/DRM buffers).
 *
 * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
 * pages via page_address() or kmap_local_page() use the match-all tag
 * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
 * Callers that store kernel data structures in these pages should not use
 * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
 */

Thanks,
Jeff

