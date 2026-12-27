Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC69606A324
	for <kexec@archiver.kernel.org>; Sun, 27 Dec 2026 12:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x1uIWqJE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QquedxDp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=326exi/0aCvLqFTjNRHRCnpUyn3lOaN4wTV1SWqEv2E=; b=x1uIWqJEOkh9o6pU6Rk6GGVMOa
	YQMrl0UZKIAlDNpVu8ewoBCOlzLOWuqNSo3rrpSN1nkl1VTRiS6ZLkI40chSeVBMH24wpJecZdb0R
	1z6YrwWJU9KI8KiXsBNBOQH4oDQmWDTHS06mNjLYcGENgA1utKu581DnSmmgZOChw1cM2xfKUeAW0
	g7HU6nSkAnFE9uwWpvb0nkUeGpAtFVt6FHz38n/kGNtFXTBdVzWQRCvKdGkMEf+TeCpXU9psGfZzn
	MEbJzesZYcoqp0NCefsY20hdCM7737s54fYe6Jg+U4fnaxefd9h2mNkUarBq7J1GM5i0DrOu3H+i6
	yphpLi6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhnZF-00000000f9M-0RfB;
	Sun, 27 Dec 2026 12:41:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhnZE-00000000f9C-02Y5
	for kexec@lists.infradead.org;
	Sun, 27 Dec 2026 12:41:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F350640649;
	Sun, 27 Dec 2026 12:41:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D69D91F000D9;
	Sun, 27 Dec 2026 12:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798375298;
	bh=326exi/0aCvLqFTjNRHRCnpUyn3lOaN4wTV1SWqEv2E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QquedxDplPsrXdwE5GqX2oSgW3kkSYhkXH5M6fAJwM0ScLqLcPc28F8LM2WNLBTOt
	 JvJ8OOYJA9F2AbffJTI6Fq2o4Vo1f8TL0YTHvIFH7AkV8p/KpknDgcvmutljaTh+tS
	 hc9uxQC4V0iBGJW3VMWKTVwyx3BvgJduXkwJZpXhTIspeqrgSoLK0QocgwKp+4WvpB
	 HBA9q2LcsPcn4VXkrIwywyjSmgQA0oQ/z5iLKj/qBG1VoOm1cK++2HbKlxDKitjlh5
	 g/GF+dP5O89J9O5wRuW9d7EBxA09VPAn7uE+0lQulpYlovFRpywF3kkVwbxQ3JPrkf
	 AYkSg7G2cLKRA==
Date: Sun, 27 Dec 2026 14:41:32 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Long Wei <longwei27@huawei.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, hewenliang4@huawei.com
Subject: Re: [PATCH v5 0/2] mm: memfd_luo: reject seal additions while the
 memfd is preserved
Message-ID: <azEHfFBX30W4sbxW@kernel.org>
References: <20261222045005.1049317-1-longwei27@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222045005.1049317-1-longwei27@huawei.com>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 12:50:03PM +0800, Long Wei wrote:
> memfd_add_seals() now rejects seal additions with -EBUSY whenever the
> shmem mapping is frozen and the call would add new seal bits, the same
> mechanism that already rejects ftruncate, fallocate and past-EOF writes
> while a memfd is preserved.
> 
> The interval matches the existing restrictions: from preserve() until
> unpreserve(), and after retrieve() until finish().  Seals that are
> already present stay addable as a no-op; in-range content writes remain
> allowed too, as the folios are preserved in place, so writes to them
> carry over naturally up to the kexec.
> 
> Patch 2 adds a non-kexec case to liveupdate.c: while a memfd is
> preserved, adding a new seal must fail with -EBUSY, re-adding an
> existing seal must succeed, a memfd that already has F_SEAL_SEAL must
> fail with -EPERM, and sealing must work again once the session is closed
> and the memfd unpreserved.
> 
> Long Wei (2):
>   mm/memfd: reject seal additions while the mapping is frozen
>   selftests/liveupdate: verify seals cannot be added while preserved
> 
>  include/linux/shmem_fs.h                      |  6 ++
>  mm/memfd.c                                    | 13 ++++
>  mm/memfd_luo.c                                |  5 +-
>  .../testing/selftests/liveupdate/liveupdate.c | 62 +++++++++++++++++++
>  4 files changed, 82 insertions(+), 4 deletions(-)

I queued it for the next cycle.

> -- 
> 2.43.0
> 

-- 
Sincerely yours,
Mike.

