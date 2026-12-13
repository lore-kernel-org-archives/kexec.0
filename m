Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BFB606A327
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 13:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K/0dyku4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS2fqUgu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2H+rIj2F71kPDVnRe+e4wkAmMk6zTPqcyuBer1zxTGw=; b=K/0dyku4HjTW8Jo4kliizifdB9
	ta4+J/LBTQOMdaiQ9pvKOh0adOO76ywZEPRIvcVjjghmfp1GQSyt1zpcpewmdm1ceD1CRhawTUZjF
	De93RlmQJHJQ2+KtQJPpzp63TgyH0I5aRC176j+m7eWgBx0L8r3dsjo3laEhStqLXipNqa2+CURkK
	ddnN5ukFOdrb+0hiWngAp0pQ05okRcT+/fiJ3divF2ogGdXTJ58Inuh17PsVfp3ki7EbHVd07488a
	D4hhWdjSHbAw53/XVvu6eOM0imiSKOQQx61C5Xl1p672mJ7Ei/N+zqy9mUvGJ5ncvNLP33fqH/Ma+
	MEfVs94A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjqS-000000050hF-1pPT;
	Sun, 13 Dec 2026 13:42:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjqR-000000050gy-206K
	for kexec@lists.infradead.org;
	Sun, 13 Dec 2026 13:42:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EBA9B42DF0;
	Sun, 13 Dec 2026 13:42:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA47E1F01562;
	Sun, 13 Dec 2026 13:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797169350;
	bh=2H+rIj2F71kPDVnRe+e4wkAmMk6zTPqcyuBer1zxTGw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CS2fqUgueTRf8RDo4W1wjB6aOxycQ9d3aMOZz9aNNggK43w61Dtp0v3Lseh0bHXiw
	 4Hi+5M6vHTOjUMIv1gC2RkaalDf7zhUwd4y2NU+wmpZb1TA+WcgAwNkTzFzqPZCK2j
	 U2tfnk65pQxf/NOZTfYS2znZhOhXrghH885f0ZSAj9eXnW4sIfBsbzbcrioO8S5V0F
	 vZBKMe0x8I9UfjD8gq4NON0mSw/FsPJ4AQMACjCcp0euXfmnrm6A6iIQy2BjVzOPjK
	 cP44haWOH4urBmwsk3w7/Cj3PwX1mLrlTdpbH+L1ZRD01WUJOkaCakjO1r+EfCcSBF
	 PP74xl1Rzt1Zg==
Date: Sun, 13 Dec 2026 15:42:22 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, kexec@lists.infradead.org,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Frank van der Linden <fvdl@google.com>,
	Tarun Sahu <tarunsahu@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Suseendran Bhaskaran <suseendranb@google.com>,
	Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com,
	sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/3] mm/cma: honour memblock flags in multi-range
 search
Message-ID: <ax6gvorystz9ohV6@kernel.org>
References: <cover.1796764025.git.chris@chrisdown.name>
 <214637e4acde19c22a6e26139f0bda7265650f69.1796764025.git.chris@chrisdown.name>
 <7984693c-5cc6-4ca3-ac2e-4f271bede8a4@kernel.org>
 <axmdfizO_6qL_Hgy@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axmdfizO_6qL_Hgy@chrisdown.name>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On Wed, Dec 09, 2026 at 01:27:10PM -0500, Chris Down wrote:
> Hi David,
> 
> David Hildenbrand (Arm) writes:
> >It's absolutely disgusting to leak these KHO details all over the place.
> 
> I think that's fair enough. I have also been having similar thoughts when
> working on the other issue with memtest= [0].
> 
> As an experiment I made for_each_free_mem_range() have the same logic as
> memblock wrt what it will and won't allocate. I think that would fix both
> this and the issue in the other patch I posted (although
> calc_nr_kernel_pages() still wants to count everything, so it would need a
> way to ask for that).

A side note: calc_nr_kernel_pages() has unclear semantics, gives really
crude estimate of the free memory and completely misses ZONE_MOVABLE so I
think it should go. But since it means changing memory estimates for large
fs and net caches it won't happen fast :/
 
> Mike, would you be open to something like that?

I think the idea is fine, can't say I liked how it came out in the patch
you sent:

https://lore.kernel.org/all/21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name

Particularly memblock_free_range_flags() in memblock.h :-)
 
> For 2/3 and 3/3 I'd like to keep cma.c out of it too. hugetlb_cma could
> allocate its area with the HugeTLB memblock allocator and hand it to CMA as
> an already reserved area, which I think is what Mike had in mind in [1].
> Does that sound reasonable?

Yes, that's pretty much so. cma_declare_contiguous_multi() is a hack
unrelated to KHO, CMA should not care about how to allocate memory for
hugetlb.

I think that hugetlb_cma should use memblock to allocate the memory and
than pass that area(s) for CMA to manage.

Than KHO awareness stays in memblock as was intended from the beginning.

> Thanks!
> Chris
> 
> [0]: https://lore.kernel.org/r/c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name
> [1]: https://lore.kernel.org/r/ahyAhyVGzXdrigIw@kernel.org
> [2]: https://lore.kernel.org/r/agmS5yZRflzN1M8U@kernel.org

-- 
Sincerely yours,
Mike.

