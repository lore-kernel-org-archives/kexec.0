Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C34B606A321
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 22:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LuyncTii;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l62VqpnW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+UPOH/cC+qRkj4U+4wEldGpNNG+lLY6vt0JD5oLZn8E=; b=LuyncTiiDR9TrK
	jbo8bXOq0u3FA/HFq6IF+VBWhMaU1bXkQOkn/r0nrBM3KXyW9x7iZ1AV//GHPq1mL/Pg/orMMnpEo
	+W8fPYnqH2nRfWilfWPVjwtow+f6XEQkiBiba8yGGmVo9zhaRZ2XmWzzOdkbHwHctoxzN+L7Lm3EX
	N2n5bXCNHiAI1y7kaBopCfs0MyK/qffyKxCgBfDQ8C4lFv2+lNjI12fdQw5zkOPLwGEIfbE4CE523
	O/+sjDwiQQKGABFDALCoGpO+/VULML6/dhVyI9p90t9tP6Nlvy3/7T3VrMwO1S0wsov8DWPq/gfqT
	our6CS9/QbVnE20B7d8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdxTk-0000000FIBz-1YyZ;
	Wed, 16 Dec 2026 22:28:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdxTi-0000000FIBQ-3ihA
	for kexec@lists.infradead.org;
	Wed, 16 Dec 2026 22:28:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 61EBE4196E;
	Wed, 16 Dec 2026 22:28:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768631F00936;
	Wed, 16 Dec 2026 22:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460086;
	bh=+UPOH/cC+qRkj4U+4wEldGpNNG+lLY6vt0JD5oLZn8E=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=l62VqpnWRIbztrd9jsFUvn82Au1Ehr9QUjzLd2NRQ2m83/BAYlRmGurchTU42cCZJ
	 UugtF+/vWBFLs8TgfhU6Gmjqo54gHoK6MoBOVUe9nZ/M7VMetB97FI+BHiEpKBM2s/
	 0qyvst40IzAOrC+ZaVIzFr3IBD8v4CtkjzX616ixOlbfZVpvBT76LSNmTF2UdZODJx
	 FBNxeG1fb5iRz9OuDxWHrUOqG4OHCqjCgVmxhCKRqxms9LXtpJV8+lm6sJ++tJ9NG1
	 xgj/M/kT8S8+IimutMrul9nI3O41mMwRRBifeVKxwBUnuIXsnD/mKvdQ+8pRj37zbg
	 vya4IQGSq/Iug==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/2] mm: memfd_luo: pick up seals added after
 preserve at freeze
From: Pasha Tatashin <tatashin@kernel.org>
To: "longwei (I)" <longwei27@huawei.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, rppt@kernel.org, 
 pasha.tatashin@soleen.com, pratyush@kernel.org, shuah@kernel.org, 
 akpm@linux-foundation.org, linux-mm@kvack.org, kexec@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 hewenliang4@huawei.com
In-Reply-To: <6e2e475d-6e95-4baf-a531-5b76d8e992b7@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <179721961025.2127881.7900370718141885444.b4-review@b4>
 <6e2e475d-6e95-4baf-a531-5b76d8e992b7@huawei.com>
Date: Wed, 16 Dec 2026 17:28:04 -0500
Message-Id: <179746008421.365485.9323261742568399381.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3050; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=Az69jKupQBcjuCKPgidUVEZ5mMv6kUpM1JkgfLm3gnc=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrIxB0WDQqOVodNn5z9NMG5TOjciUQV+R1sB4wt
 ZNPKZsVTbWJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayMQdAAKCRC7dyhM23N6
 3o4gD/9hvYpiPl9uKH7feZAwW2e9UYdNKRisKLc0XziQLdeQmXINfrCAdHKoc2d2QfXQhIq1pxK
 wq5BdEGKQem35yJiiyqYFpYl0su6hdIuwzYvaZHu8HaO/h2+wqTuOHu+LqE/LgtbPSZlQCuNgfQ
 sW5P94+LYh0hCqn888SpmEKaLxHADL8CpVMLjHWMdFRwy1rqbp6MSNJ+TcEGbtnILmEmR6MhVSN
 TYX0xeL25mHNx32A82HIw7YRuGGqC5IxqMzqPB272hr6MeGC4EdLVFEswnRvGgxxq3LoL55Va9t
 zA/JzlY/4NvsQyuuEbOrlOq6sxTF1RXaRg26zmcr8Qi8k0wuGReyZ6dPnSBf5cp9pAEm5z+n3sB
 RRxrxDDTwy8OeCh8zrGm6P2OYICV3zu2dyMyqsjWCXsnQKuKL00v1sBM9tzItkw+x2n16DIB8QK
 ui0mmhIrYiC4sgDlqcdgif45gCcIzYDr/9KPtGkhq2CAYdhWOG49dnbdm9ov2e1Zf+tguu057NH
 cecpvQK5ObX1jruqzCV8y1Rc9z/+z0gwgnusuDIIUQXWyjboVM1he/xeDNxsJfMkjFTpI6aSNMq
 CQLHB6Xs1RYK5LpW5emgxkyKUR385ku9IL4xh6MhsoXx5fSNwKXbAc6zWs6QkVLMUUvI2+RcuRv
 8CuvBYIsBv6HIYw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-14 14:37:14+08:00, longwei (I) wrote:
> Hi Pasha,
> 
> Thanks for the suggestion. I agree with the general direction: consistently restricting what can be done to a preserved memfd would remove this class of corner cases altogether, instead of chasing each of them individually.
> 
> Looking at the current tree, much of this is already in place: SHMEM_F_MAPPING_FROZEN (set at preserve, cleared at unpreserve or, across kexec, at finish) already makes ftruncate, fallocate and writes past EOF fail with -EPERM while a memfd is preserved. So the remaining gaps are seals added after preserve, and in-range writes / writable mappings.
> 
> Before I start on an implementation, a few points to confirm:
> 
> Should in-range writes and writable mappings also be blocked while preserved, or stay allowed? The folios are already captured at preserve, so later in-range writes would be carried over naturally; I want to know whether the intended invariant covers content as well, or only properties like size and seals.

The invariant is about keeping the index-to-folio mapping and serialized 
properties (size, seals) immutable while preserved, not freezing the 
contents. Workloads (e.g., VMs backed by memfd) preserve their memory 
while still running and need to keep reading and writing the existing 
folios right up until kexec (and after retrieve before finish). Since 
the folios are already preserved in place and marked dirty, content 
writes carry over naturally.

> 
> Should F_ADD_SEALS on a preserved memfd return -EPERM for all seals? Note that adding F_SEAL_WRITE already fails today with -EBUSY because preserve holds references on the folios; if the frozen check comes first, that errno becomes -EPERM. I'd lean toward -EPERM for consistency with the other frozen-path failures, unless you prefer otherwise.

Actually, -EBUSY is better than -EPERM for F_ADD_SEALS. On F_ADD_SEALS, 
-EPERM would signal a permanent condition.


> 
> Since the restriction rides on the same frozen flag, it would also apply after retrieve() until finish(), like the existing restrictions. I assume that interval is intended for seals too, and will make the selftest cover it; please confirm.

Yes, that interval is intended too.

> 
> For implementation I would put the check in memfd_add_seals() itself, keyed on the shmem frozen flag (generic shmem state, so no LUO internals leak into mm/memfd.c). Any preference against that?

I would say, that's the right place.

A small memfd_file_is_frozen() helper in mm/memfd.c (mirroring
memfd_file_seals_ptr() and calling a shmem helper in
include/linux/shmem_fs.h) keeps LUO internals out of mm/memfd.c.

> Once the scope is clear, I'll replace the freeze-time re-sampling patch with one that rejects these operations while preserved, and convert the selftest to a non-kexec case in liveupdate.c as you suggested.
> 
> I've also replied to Mike's review of the current patches separately and mentioned this direction.

Sounds good, thanks!

-- 
Pasha


