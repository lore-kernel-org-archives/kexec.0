Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F56606A32D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 09:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AmS/GxBp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2VRa9yq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jCTBsiW5JBbikOHdqemZ1ousrYpHKk1fDqrhIDPd2rY=; b=AmS/GxBp0iYUkv
	iAtBHLGTmwfPoIIlQnKqMFYM9+qOz2ODhm0KsfzPZTdxBW72GwLgV7p5VCRRPnB0Ws1Z80Tx/nOqa
	GEVK42Ivzu9uqd27UMsOv/OzmI8+wDpGEvlt6EAgQvJvgVhyBKE9zisU2NiFbmtOunLwKwjzcvgW4
	jGMV7l7ckjPNHNN6Xb6f3gXNkLENM1jDiFgV6/NqHU1Q9VuAGqw5JEuyiltrgG/Mz4AJnZoGhmtfq
	o4ANxKlNCPIfRmPWOS3Yznqur1vvcoVc3TEBB3qJuyHP+0/fMHZKWd+N1Cs3q/p6EbsPMrW+RMu97
	QygI1s0ETmI4OSEic9Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEJw-0000000BSgo-2JKz;
	Wed, 09 Dec 2026 09:50:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEJo-0000000BSfu-344q
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 09:50:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2FDAD621A2;
	Wed,  9 Dec 2026 09:50:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ABFC1F0092B;
	Wed,  9 Dec 2026 09:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809835;
	bh=jCTBsiW5JBbikOHdqemZ1ousrYpHKk1fDqrhIDPd2rY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a2VRa9yqPQdD3bGjH7c4MRleNyYhH2zBrX8jxgcTU+8iQ522XDQ2fmo6SZuquDNiZ
	 +HzgzPzfcQO6tQQ3Ku++xmGoY6Ar5xJDVfNQJB34pzBZyoOUu4MigzY1Lwf4nB2z3d
	 aMv7KXUM2iuQUcI8ZIcZXr4dl6Tyd1RUcaFBPtiW4cs0TtjPO/1k8V9ELrbSX4RBqo
	 QnY8HIDIEmSWNrqe8xPJJsGOMVNVbf/uAyrXUPY1JCNS4vMdCVXoQD7N/zXG+Ho1q9
	 aeoHWGxo4kRtT2bYxhB2hq2njxqbAZ20HS77lL1mvPYl2glAyxlQMZeN/upr+E45kl
	 Iq+7iGS2Aw4vQ==
Message-ID: <sashiko-outbox-258444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] powerpc/pseries: Update crash FDT on DLPAR CPU
 add/remove
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>
Cc: "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Chris Down" <chris@chrisdown.name>, "Dave
 Young" <ruirui.yang@linux.dev>, "Hari Bathini" <hbathini@linux.ibm.com>, kexec@lists.infradead.org
In-Reply-To: <20261209092837.707973-10-srikar@linux.ibm.com>
References: <20261209092837.707973-7-srikar@linux.ibm.com>
 <20261209092837.707973-10-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:50:35 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] powerpc/pseries: build failure with CONFIG_KEXEC_CORE=3Dn in
  hotplug-cpu.c
--

commit 7df35af8c84e6523b6b01643016dfd53070d2dc6
Author: Srikar Dronamraju <srikar@linux.ibm.com>

powerpc/pseries: Update crash FDT on DLPAR CPU add/remove

This commit invokes crash_update_fdt() from pseries_add_processor() and
pseries_remove_processor() so the crash FDT is updated when CPU cores are
added or removed via DLPAR.

> diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/=
platforms/pseries/hotplug-cpu.c
> index 9c23d234b4e1f..ee99adf7c9baf 100644
> --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
> +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> @@ -23,10 +23,13 @@
>  #include <linux/cpu.h>
>  #include <linux/of.h>
>  #include <linux/slab.h>
> +#include <linux/kexec.h>
> +#include <linux/crash_core.h>
>  #include <asm/prom.h>
>  #include <asm/rtas.h>
>  #include <asm/firmware.h>
>  #include <asm/machdep.h>
> +#include <asm/kexec.h>
>  #include <asm/vdso_datapage.h>
>  #include <asm/xics.h>
>  #include <asm/xive.h>

[Severity: High]
Does including both linux/kexec.h and linux/crash_core.h break builds with
CONFIG_KEXEC_CORE=3Dn?

hotplug-cpu.c is built under CONFIG_HOTPLUG_CPU independently of
CONFIG_KEXEC_CORE.  When CONFIG_KEXEC_CORE=3Dn, linux/kexec.h skips
linux/crash_core.h and defines static inline stubs for crash_update_fdt()
and the four !CONFIG_CRASH_DUMP crash_kexec helpers.

Including linux/crash_core.h right after redefines the same five static
inline functions, breaking compilation.  Dropping linux/crash_core.h avoids
the duplicate definitions, as linux/kexec.h already includes it when
CONFIG_KEXEC_CORE=3Dy and provides the crash_update_fdt() stub otherwise.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209092837.7079=
73-7-srikar@linux.ibm.com?part=3D3

