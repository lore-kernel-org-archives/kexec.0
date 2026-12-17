Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DDF606A32E
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 13:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UCgby/2i;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+DBTRs1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jtN2Az5F1bZ8MFiT7ooPVFCtfYFL7iWKuOE9C0a9V5s=; b=UCgby/2iliggF3E6U1gYyLqOdw
	VyEA5nMBNG8GaVEZddCUHhwa1S1VLCgQJRFrbGw1qB00we/MDD6KyagapkGG5Un5PHJu7ZpYCwRv/
	ku/f4DlM3tV88+T3Gmp78SKAM+oZ5Vfg08yZrD0hN1/6f3AmAOqsHthlhNeyZkcwJ64fk0GlyRSls
	BV069UQyf6YWKlM1cgHpBtvD3RGOOmqcK33ER1au7tio2U6r9VUp4sFe7JGsvd5wJ5Ik4NLBrLKT4
	HrFvbmStlnPC8e6Gg8dCaESN+CKjEcrX8jUArrLAL+4UakUw47bhcCdNiTloRwyisqQE0gCVBcGu3
	ocWzFHrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBmN-0000000Gvei-2l97;
	Thu, 17 Dec 2026 13:44:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBmM-0000000GveP-0L46
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 13:44:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5357862582;
	Thu, 17 Dec 2026 13:44:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3BD31F00936;
	Thu, 17 Dec 2026 13:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515057;
	bh=jtN2Az5F1bZ8MFiT7ooPVFCtfYFL7iWKuOE9C0a9V5s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G+DBTRs1VYFlFuoaqOS7p5NLCtZErTJz8KIl4alEDQ6oZgr0SIgoxJ56CayEA/6+i
	 xgTOCkxjhw9ayzDFc2xwWKndx9Fx6biHX2R78FjrgDZaUHQJMF3gkiE+L4BrTYd225
	 d9zNvmdLt8eJ1qNJEvBBshnGLpPUEjkzMfTysSfXLRf9gS64JXrzbctUJaPGagySMo
	 eCVbZ+yRBUV0dZ21FZ/Msfz72jtcC181V/CFxb89nMnP/wR9oQDj/04uz0tJbMqIJ7
	 ePjNltakNMwidK5Wfz8Elq20dJLpWoM6+7snydoYc04hQzDFXi/wigjJ02XHWLbVHO
	 DmgXvrQsx5CnQ==
Date: Thu, 17 Dec 2026 15:44:08 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Mukesh Pilaniya <mpilaniy@redhat.com>, Jonathan Corbet <corbet@lwn.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	kexec@lists.infradead.org, kernel-team@meta.com
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
Message-ID: <ayPnKKOKxFps9886@kernel.org>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
 <axmSHD658nhKrC8r@chrisdown.name>
 <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
 <axxK87BxpolmhEgv@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axxK87BxpolmhEgv@chrisdown.name>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 02:11:47PM -0500, Chris Down wrote:
> Hi Mukesh,
> 
> Mukesh Pilaniya writes:
> >I hadn't checked your other patch at the time. Feel free to use
> >Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>
> 
> Thanks for the review!
> 
> We may also want to hold to see what people think about my other patch [0].
> It makes for_each_free_mem_range() only walk memory that memblock itself
> can allocate, so it fixes this for everything that uses the walk rather
> than only for memtest, and then memtest.c doesn't need to know about KHO at
> all.
> 
> If we go that way then this patch isn't needed, so I think it should wait
> until Mike has said which way to go.
>
> The two do behave differently for users, but not in a way that matters too
> much: with this patch memtest= is skipped on a KHO boot and with the other
> it still runs, but it only tests the KHO bootmem.

I don't think it makes sense to memtest KHO bootmem, but OTOH a KHO
condition in early_memtest goes against David's preferences.

I like the idea to have a free memory iterator that walks the same regions
as memblock uses for allocation, but I wasn't happy with the proposed
implementation [1].

Let's revisit it next year :)

And I think there are other related issues that we need to solve so that we
won't be piling fixes on fixes on fixes.

- cma_declare_contiguous_multi() is quite a hack and we need to deal with
  it so that we could abstract hugetlb_cma allocations similarly to how
  Pratyush abstracted "normal" hugetlb.

- It's not entirely clear what calc_nr_kernel_pages() should count. The
  only user of the counters it sets is alloc_large_system_hash() that's
  supposed to scale the large hashes according to system capacity. But that
  capacity does not take into account things like hugetlb or ZONE_MOVABLE
  that could significantly reduce the amount of memory available to the
  kernel. I'm looking into cleanups in that area and will post something
  after the merge window. This might eliminate memblock scan from
  calc_nr_kernel_pages() or whatever it becomes.

[1] https://lore.kernel.org/all/ax6gvorystz9ohV6@kernel.org/
 
> Thanks!
> 
> Chris
> 
> [0]: https://lore.kernel.org/r/21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name

-- 
Sincerely yours,
Mike.

