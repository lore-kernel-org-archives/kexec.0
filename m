Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEF7606A32D
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 11:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gI80R2uG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALwA30Fg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/z6Qq8VORUWkobvNXwR5w6XIS1R1RNE8zkb5cgqd92c=; b=gI80R2uGc2goNd
	F9m1CSSqPFoGwHQ2jHcysQPsqA3mLANJt0SCikLtMVG5aAm970fNuyge8goTU0A7UBMAnXdW4Wb56
	8UeFQZpACM0VfxJ1JyeqMWnH3kGrtxmhfitpR3XkiWSa/3Zoj6qEm56G7Jk0yEc7ucpNKupbB/GHV
	bDfGf1nOw0yvIoPzuDJUwl9JY/08d+3gR6KLxN/wKv4puLK5aBWcfvkYcGnXGFrpI6ZL/h+iPNVre
	u/fjLULed+G3vvPqrWE9M09t+KSowKDR3ckX+hPdViYC2FVGSFyJZYjdlri+pcxPXTzJojRwogHnf
	33LTmlC2VSn9YClZdsgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchVv-00000004fe9-3NiS;
	Sun, 13 Dec 2026 11:13:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchVu-00000004fdj-3e6R
	for kexec@lists.infradead.org;
	Sun, 13 Dec 2026 11:13:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9CEF744DAC;
	Sun, 13 Dec 2026 11:13:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B25B1F01562;
	Sun, 13 Dec 2026 11:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797160390;
	bh=/z6Qq8VORUWkobvNXwR5w6XIS1R1RNE8zkb5cgqd92c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ALwA30FgqqD0NBOI4TvY91nM/9biltCqQCL1FWJ2+QJiuWe34rvKfE/RZTKVgESxQ
	 uIJ3QNUSzFcYmFGw9YBpLXJM8sz6QF3YW1Kom3/on0WlkeurZdSCqGhdg+tFWtUFHl
	 SD2CJ5xP0KUiUvziReqhelcP43mInIeW6ye4pxr2a68ey4BGJ3l7x+sDC2ikA2teFo
	 WK0S3R1Hiuk09JsiR2nonO7LgYjvfsvaM/LxUVYV1OS8G57u/YNnq0N9Ikv9HF3Yq+
	 Rild83rYFrzPeQs/GlvfgHO8T3gKTQn0uGz1VXv2fZdeVfS52HKo8lFzCY/DKnTvKr
	 oJXhSC8qH/d4w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/2] selftests/liveupdate: add seal-after-preserve
 kexec test
From: Mike Rapoport <rppt@kernel.org>
To: Long Wei <longwei27@huawei.com>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
 shuah@kernel.org, akpm@linux-foundation.org, linux-mm@kvack.org, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, hewenliang4@huawei.com
In-Reply-To: <20261130023247.2728481-3-longwei27@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <20261130023247.2728481-3-longwei27@huawei.com>
Date: Sun, 13 Dec 2026 13:13:01 +0200
Message-Id: <179716038182.3624414.15183538167807587048.b4-review@b4>
X-Mailer: b4 0.16.1-dev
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

> Add luo_seal_after_preserve, a kexec test that preserves an unsealed
> memfd, adds F_SEAL_GROW *after* the preserve (which used to be silently
> lost across the handover), and verifies after the kexec reboot that
> both the data and the seal survived.
> 
> The test creates its own memfd instead of using the
> create_and_preserve_memfd() helper because the helper creates the memfd
> without MFD_ALLOW_SEALING, which makes it unsealable forever.  It is
> registered in TEST_GEN_PROGS_EXTENDED and TEST_NAMES so it runs in the
> vmtest CI.
> 
> Signed-off-by: Long Wei <longwei27@huawei.com>
> ---
>  tools/testing/selftests/liveupdate/Makefile   |   1 +
>  .../liveupdate/luo_seal_after_preserve.c      | 170 ++++++++++++++++++
>  .../selftests/liveupdate/run-vmtests.sh       |   1 +
>  3 files changed, 172 insertions(+)
>  create mode 100644 tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
>
> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
> index 634211c666521..03bb09bb98674 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -6,6 +6,7 @@ TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
>  TEST_GEN_PROGS_EXTENDED += luo_multi_session
>  TEST_GEN_PROGS_EXTENDED += luo_stress_sessions
>  TEST_GEN_PROGS_EXTENDED += luo_stress_files
> +TEST_GEN_PROGS_EXTENDED += luo_seal_after_preserve
>  
>  TEST_FILES += do_kexec.sh
>  
> diff --git a/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
> new file mode 100644
> index 0000000000000..19239a55ca371
> --- /dev/null
> +++ b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
> @@ -0,0 +1,170 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/*
> + * Copyright (c) 2026, Huawei.
> + * Long Wei <longwei27@huawei.com>
> + *
> + * A selftest to validate that a seal added to a memfd with F_ADD_SEALS
> + * after the memfd is preserved is transferred across a kexec reboot.
> + *
> + * Note: the create_and_preserve_memfd() helper cannot be used here because
> + * it creates the memfd without MFD_ALLOW_SEALING, which makes the memfd
> + * unsealable forever.
> + */
> +
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <stdio.h>
> +#include <string.h>
> +#include <sys/mman.h>
> +#include <sys/syscall.h>
> +#include <unistd.h>
> +
> +#include <libliveupdate.h>
> +
> +#ifndef F_ADD_SEALS
> +#define F_ADD_SEALS 1033
> +#endif
> +#ifndef F_GET_SEALS
> +#define F_GET_SEALS 1034
> +#endif
> +#ifndef F_SEAL_GROW
> +#define F_SEAL_GROW 0x0004
> +#endif
> +#ifndef MFD_ALLOW_SEALING
> +#define MFD_ALLOW_SEALING 0x0002U
> +#endif
> +
> +/*
> + * 32-bit architectures using the generic syscall table only have
> + * __NR_fcntl64; 64-bit ones only have __NR_fcntl.
> + */
> +#ifdef __NR_fcntl64
> +#define LUO_FCNTL_NR __NR_fcntl64
> +#else
> +#define LUO_FCNTL_NR __NR_fcntl
> +#endif

None of these fallbacks are needed. lib.mk builds selftests with
-D_GNU_SOURCE, so <fcntl.h> already provides fcntl(), F_ADD_SEALS,
F_GET_SEALS and F_SEAL_GROW, and <sys/mman.h> provides
MFD_ALLOW_SEALING. Other selftests, such as drivers/dma-buf/udmabuf.c,
just call fcntl(memfd, F_ADD_SEALS, ...).

Please use the libc fcntl() wrapper and drop the #ifndef block and
LUO_FCNTL_NR together with <sys/syscall.h>. libc already picks fcntl or
fcntl64 as needed on 32-bit architectures, so the problem that v2 fixed
goes away too.

-- 
Sincerely yours,
Mike.


