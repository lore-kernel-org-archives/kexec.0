Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A26E606A31D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 06:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W/UdTXMc;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=h2XkTE8G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U4Wsx0zjlkyGeVV36IKqEmJtkj2N7J0v+xv/kfq6WLM=; b=W/UdTXMct6LMVDqONz3qgqdZ7V
	E5I4q/Zxg1TezIxuh+dvUwZgFhqaNGmKzLT117ZqP86W9xVibZ3GIV4DG/X/R8Kn0u/O0Gv/x+NE+
	EUOaFu6sVAp0h4H3sOZ0afMKIDH+wO/i93ui9KjcczXOsuEkD41rVN1NyxlhJHBem2QIiF1ajQ0G2
	fSAns5sn0UDktdfUoSg5uKnZ0e+bGYIC9gRPfC1O3/xUHvNKLtc5smdpX9zZinh336fQG67V6ydG5
	XqARQtC9f0E2v9soaLGs/HtAccvUVJeFCecNQREbgamsqs/BaiBKuZmYx0KepxYQjMHXuYzcZ12Ik
	n0Vc9zdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoXm-00000008GkG-47hK;
	Tue, 08 Dec 2026 06:19:19 +0000
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoXg-00000008Gjr-3lBH
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 06:19:14 +0000
Received: by mail-yw1-x112b.google.com with SMTP id 00721157ae682-8b3402105b9so27723257b3.0
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 22:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796710751; x=1797315551; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U4Wsx0zjlkyGeVV36IKqEmJtkj2N7J0v+xv/kfq6WLM=;
        b=h2XkTE8GSTJ6v058dLXfK8CyRKcJYhDCEu/gso8h2Lm2LJPyS3Eo3o0t5LORvlpzpZ
         3xftgJI6GbF0j4NE8gNrAV+rk2OiG9X4BM1mV+uDhNKlBVENI54M5eq4cV87hzmDe7qv
         hrrRVwSd3Cja2OHlT1dWlYSbgkKA4GeyTIjaA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710751; x=1797315551;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U4Wsx0zjlkyGeVV36IKqEmJtkj2N7J0v+xv/kfq6WLM=;
        b=p/mZNDQoL0Yn33sp4sGOIvJhGqPf14KjGlyXGS8w44HBctdO1CWbj9gF1Qs2gpxaAT
         6/zkHHAvfiD9/ViMW/E5eeh0AWEEhmZOLNTIa8ZCS9Tl4BSBopI70oKwLD710N0ZE1uB
         RtqEa1QZp1PEAJPUfIghAPW03Z66EaKj2oMdkpeQfSONn9ap369QDC1DFPoQCk88qvbV
         7c1Ff9EhyLLwDhCLXda7ipx3bh9pG0oiIuYml6mI3nQr5tlvCC533WwpGLcDoIfBZkq3
         nNABwKNZasKjpwxC9Ra9wDrmmqq1T+pf7n9TIVqo/HPexgTXqGKp9J8DG4zxDCuV4+ns
         szXw==
X-Forwarded-Encrypted: i=1; AL+hErGGRntoCqX34qzU8ds5CGlVGOcOHCEVjFBc8+TGcopIc4Oxfjt8u1Gfincelc3tXGcykbh90A==@lists.infradead.org
X-Gm-Message-State: AB4q+uHsJcYWHGAtqW5ko+hE4zy+xWPUZeKiGIZyk0G7rK0wXtnsay6t
	AhPrOYbBiOlnG2xiowZsgjgz2wXiB0bXQewvPAsUKLFxvqE0NF2S7ZR9widBrY3+b2Q=
X-Gm-Gg: AZFdTZeDKySQiuTMCFRANSzIwYyyn3Gc89zytY36YqFmFUtzdAqssUFWmmU+lMLmXNx
	mShJ/q6OVbmWECfjOt7MZpPY+t/obkPztqRMVmGCdSYPB6gWJC8pPVc7cLiOoZRBCsLZheRdl5d
	DgXYB23gb2jIVNpmVGOtzk/+l9HHS2pK8HBpB1pOHtqNjITLi5vkIHQxU1SRVKgDCK/zUjgctye
	IocRh7qwPoDxKI6bwRCW2dBJ1VY3F8q84NOkPngDTPhblvf+Awtq+8DqWwFoE4rHL6y7PsU5XNn
	59yxMAxsBS0+FAbXA+dbSm9lRoFa/lprdHyB3/IXaNYlR9PTpO/xrlI3XKxDV2t6OFtY5PLlC+H
	lLp/c0yh9olmGRT1hy9nSKFQegn+gWEyqejhNXRpu0vvi0/uFaDg4q/nBIhxjanOeDBL0HbjFxu
	zi+Z9KYVGhUQMnGwXLDJzwxT1KKkKeCTjPg486XpXjIbmno125LTgagD+pt96teNhlgDXgsF7AF
	o61iHeXor9THz9F3ZcOykL2ZwhdbixCrJEZ8P/OGbEOuECn997DJbT1II8I0+qHJqa2eGBJGGY1
	zBzNSoMvQPmxc5ltKJ6w8sNyypf3KI4eNHsR9NQBvM4WY5bVa2PvKTff5nJ4ang5UFrDlJpRatM
	hMte+xP3/xCJUb0nJYVKzi4cFOz3Gr0FXbwLLKhIADORATm8dflwzWMsP5FFIfiJQQl8awrbKEk
	t7nMSZkCRo6j4ZqarKMtfpSPOZYlQdebA5FuAMIRhcQzdwwFwCTidROA9ry9D4eQRQezOvXyJce
	uZTm1wvnRXm4c9W/hBvt2k=
X-Received: by 2002:a05:690c:6f82:b0:8b5:bc5c:4f8f with SMTP id 00721157ae682-8b660d4f4eamr48607287b3.48.1796710751377;
        Mon, 07 Dec 2026 22:19:11 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6608676d6sm56401167b3.12.2026.12.07.22.19.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:19:10 -0800 (PST)
Date: Mon, 07 Dec 2026 22:19:06 -0800
From: Chris Down <chris@chrisdown.name>
To: tarunsahu@google.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com,
	linux-kernel@vger.kernel.org, Zi Yan <ziy@nvidia.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org,
	Frank van der Linden <fvdl@google.com>, Rik van Riel <riel@surriel.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
	non-CMA -> CMA migration)
In-Reply-To: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
Message-ID: <axehWlyhEJx5Qd2s@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_221912_972947_0BD9F6E9 
X-CRM114-Status: UNSURE (   8.82  )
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

Hi Tarun,

(Tarun and I discussed this a little elsewhere, but also leaving some
breadcrumbs here to help future readers.)

tarunsahu@google.com writes:
>1. Are others seeing this in production or testing (either with small/
>   moderate CMA like 10% / 64 GiB or large CMA like 90% of RAM)?

We saw this in production at Meta in July [0], and in our case most of the
CMA in question belongs to KHO.

That was a 7.1-based kernel with KHO on by default booted with
hugetlb_cma=6G (these are relatively boring and have one NUMA node).

From what I saw it goes something like this:

KHO's scratch areas are MIGRATE_CMA and 2x the size of what the kernel has
allocated from memblock, which includes CMA areas (and before Mike's
3ac98437016c ("kho: fix bootmem sizing") anything allocated on a node was
counted twice, too). So on 64GiB hosts, which otherwise reserve about
1.4GiB at boot, I'd expect 4 x (1.4 + 6) = 29.6GiB of scratch. Tellingly
the reserved count in their boot Memory: line went from about 1.4GiB to
about 30.7GiB, which with the area itself is over half of the host.

Allocation failure warnings then went up several times over, and as you can
imagine we then turned KHO off. Most of the reports I've read are plain
exhaustion with CMA full as well, but at least one looks like your case in
GFP_ATOMIC:

    Node 0 Normal free:7306324kB ... inactive_file:38532644kB ... free_cma:7216116kB

Going by the code, with Mike's fix the 6GiB area would still add 12GiB of
bootmem, so I've posted an RFC which leaves hugetlb_cma out of the sizing
[1], though that only shrinks the problem.

[0]: https://lore.kernel.org/r/axTNg2I4HQ0QUmOm@chrisdown.name
[1]: https://lore.kernel.org/r/cover.1796592593.git.chris@chrisdown.name

