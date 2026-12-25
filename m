Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D3D606A31A
	for <kexec@archiver.kernel.org>; Fri, 25 Dec 2026 02:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S1NlTYml;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Asgle3gV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yT1VMHNUBNt41AszIv02dfYHtebTxnVKgaNrw0/W9nE=; b=S1NlTYmlrDxp8n
	+wjgOMjGlNeytsMb5qHdDTMQMvagJ+xSPpiRGVxLiVV91dD07krrdhFRS000Zt+N2ObwIDaF5aGGg
	7vVCi99d1qtLyqQSQPSvFmBM20ia00pQ+l8EJ9mLEtAC3sHB3brUEhxa1R3uH5eFGeqXVjnAoTR/R
	Kt5b6p0n47SKyePk4FP+8D/cfH7wQrcAVO0mxOVoqe3n+s3fzTckKurBss30hsiaW/tQhrWg9Hi9P
	5EJ6vhGGuKcOWThWkWy82EAfhwxkBKV27JarB5RLegl5NvqzT/pTR/pifaQIxOoAFntQbUhJm9f3n
	hKV8Zf3T4zfg3AZQHO4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgulw-0000000Fu1N-3i4s;
	Fri, 25 Dec 2026 02:11:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgulv-0000000Fu1H-0yes
	for kexec@lists.infradead.org;
	Fri, 25 Dec 2026 02:11:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8AD63406FF;
	Fri, 25 Dec 2026 02:11:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC911F000D9;
	Fri, 25 Dec 2026 02:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164666;
	bh=yT1VMHNUBNt41AszIv02dfYHtebTxnVKgaNrw0/W9nE=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=Asgle3gVpRlqRPoABOEn9J30rBAsdmCZTp/N0K2eYXGx9YwE8lfiDWw4/usZXoBZ+
	 DfWM1kDRTBZ+Fc5aIZjo3L1tv0NgYBM7ANfQfVSB/exTj6L0qf4RUp/U7DOBc1avRd
	 m8v0Q48Z7345DADSpBqmanX3nfGv26ePQ3FGU05IeA2v5JQDtUpHipyTv3j9JYV2/p
	 nG3FjwSeaKzPeNUzXmdfe1CqjCxhqLBgjfzOF6yI7TR3nSlZ59w7+Essf1LZgRU2KF
	 NnA78SDCAG6tEm4qvzOtzQ5LdesQPuCtdyYK9j8OmPZL8Zh5xwNlYw1Sp+sTwBj9Mh
	 abqyZiusA9IOw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 24 Dec 2026 21:11:05 -0500
Message-Id: <DNTG6B5U55WW.E4IPU7HHCJGL@kernel.org>
Cc: <devicetree@vger.kernel.org>, <graf@amazon.com>,
 <kexec@lists.infradead.org>, <linux-mm@kvack.org>,
 <liveupdate@lists.linux.dev>, <conor+dt@kernel.org>
Subject: Re: [PATCH v1 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
From: "Pasha Tatashin" <tatashin@kernel.org>
To: <sashiko-reviews@lists.linux.dev>, "Pasha Tatashin"
 <tatashin@kernel.org>, <akpm@linux-foundation.org>, <baoquan.he@linux.dev>,
 <pratyush@kernel.org>, <robh@kernel.org>, <rppt@kernel.org>,
 <saravanak@kernel.org>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-2-tatashin@kernel.org>
 <sashiko-outbox-287844@kernel.org>
In-Reply-To: <sashiko-outbox-287844@kernel.org>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 24, 2026 at 9:06 PM EST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] kho: missing Fixes trailers for commits introducing unaligned
>   FDT loads
> --
>
> commit 37d6328e89c44f0893ebfda84c495dfc2d54e586
> Author: Pasha Tatashin <tatashin@kernel.org>
>
>> kho: read 64-bit subtree properties with get_unaligned()
>>
>> The FDT guarantees only four-byte alignment for property values. The
>> preserved-data and blob-size properties each have a 12-byte header
>> and an eight-byte value. Their values are 20 bytes apart, so one is
>> always misaligned for a u64 load.
>>
>> A regular kexec with CONFIG_UBSAN_ALIGNMENT=3Dy reports a misaligned
>> load in kho_retrieve_subtree(). The same access can fault on machines
>> that require naturally aligned loads.
>>
>> Use get_unaligned() to read both properties and to compare the saved
>> address in kho_remove_subtree().
>>
>> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
>
> [Severity: Low]
> This fixes unaligned 64-bit FDT property loads in kho_retrieve_subtree()
> and kho_remove_subtree().  Should it include Fixes tags for the commits
> that introduced those dereferences?
>
>   Fixes: c609c144b0e8 ("kexec: add KHO parsing support")
>   Fixes: 8e068a286aef ("kho: update FDT dynamically for subtree addition/=
removal")
>   Fixes: 85e41392820f ("kho: persist blob size in KHO FDT")

Here and in other Sashiko reviews, we specifically do not want Fixes
tags in this series, as there is no need to backport to stable.

--=20
Pasha

