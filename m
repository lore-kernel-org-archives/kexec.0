Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83214606A327
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 04:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I6P6m7YF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niAnVm+1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ics9DA0z5Y2R+THDGt12cq+R0UmCw7qJ3LJDuOe0VLg=; b=I6P6m7YF9T3sgp
	UoghxjfPAPpCExMfp/YA1NEzXzy4KDq+JmQFwiT5Yru6gcH0iAxXYlLSkujripOJ0QG2Txto51O73
	foEf0H6GwnDOfuTWQnoJQjvP7qHwudrITQF0St1XL5+rHE47xZA7uu8+AAR9+OZldPelfCANJXYu2
	nE2rr8Z+pjXk/xrnVU901SjvDdjvNLLkX+xVuAcAgLtAHc2CfY8sC43XBgnBIyVDEvkqS9JfFFhbF
	ZPaTxhudg0XOq6mSxFHNLwqWTUfkv73k/K7kBpTdPNwpVjGk5+NMpTFVRv2hFNRyxQll1h2Gvr7Rp
	25xEHphkPbMZsRtts31A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxio-00000006CTV-0suW;
	Mon, 14 Dec 2026 04:31:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxin-00000006CTI-0b35
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 04:31:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 80813447EA;
	Mon, 14 Dec 2026 04:31:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 012841F01563;
	Mon, 14 Dec 2026 04:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222692;
	bh=Ics9DA0z5Y2R+THDGt12cq+R0UmCw7qJ3LJDuOe0VLg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=niAnVm+1/voS/QrdUMWQmyqcLm3zgwsUDMnoDOGAQny72KgoRQM/wLEPHBmoCgtk9
	 S0Tm9Rja4Mm5Uyc+yL9hN9vo/ZV6kFA+xtytICnTFwce7tUS4PS5eZsIOr3/6wzSbx
	 gfYro3q+MmO/SqZH8UzRNIGf2YnVWVs7wO4xnO+G/f20VCFu0ZwiNYnFLBKPgO7GV6
	 xft48Jw/ou1qe7UXFf6yu5u6P6e6iDUvOTdRNLYeJ+KrWPmEcN6YhbVdrEy2xSi5bU
	 WwjvS34R/b/NiYFzgaytS6Tyq9wuIIG5fmBzsFmYtNkA9axciWRWY2KEQwT2FOya5k
	 EkE4Uho43KDDg==
Message-ID: <sashiko-outbox-267797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/5] powerpc/crash: Remove obsolete
 update_crash_fdt()
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>
Cc: "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Chris Down" <chris@chrisdown.name>, "Dave
 Young" <ruirui.yang@linux.dev>, "Hari Bathini" <hbathini@linux.ibm.com>, kexec@lists.infradead.org
In-Reply-To: <20261214042153.1520534-11-srikar@linux.ibm.com>
References: <20261214042153.1520534-7-srikar@linux.ibm.com>
 <20261214042153.1520534-11-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 04:31:31 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] powerpc/kexec: dead code left under CONFIG_CRASH_DUMP for
  update_cpus_node()
--

commit 1aad69b885a98726efccc697d8d94ffccfe5bd96
Author: Srikar Dronamraju <srikar@linux.ibm.com>

powerpc/crash: Remove obsolete update_crash_fdt()

This commit removes the obsolete update_crash_fdt() and get_fdt_index()
helpers from arch/powerpc/kexec/crash.c and skips CPU hotplug events in
arch_crash_handle_hotplug_event(), since DLPAR CPU updates are handled by
crash_update_hotplug().

> diff --git a/arch/powerpc/kexec/crash.c b/arch/powerpc/kexec/crash.c
> index 775895f310379..605cd5e095d90 100644
> --- a/arch/powerpc/kexec/crash.c
> +++ b/arch/powerpc/kexec/crash.c

[ ... ]

> @@ -555,63 +554,6 @@ static void update_crash_elfcorehdr(struct kimage *i=
mage, struct memory_notify *

[ ... ]

> -static void update_crash_fdt(struct kimage *image)
> -{
> -	void *fdt;
> -	int fdt_index;
> -
> -	fdt_index =3D get_fdt_index(image);
> -	if (fdt_index < 0) {
> -		pr_err("Unable to locate FDT segment.\n");
> -		return;
> -	}
> -
> -	fdt =3D __va((void *)image->segment[fdt_index].mem);
> -
> -	/* Temporarily invalidate the crash image while it is replaced */
> -	xchg(&kexec_crash_image, NULL);
> -
> -	/* update FDT to reflect changes in CPU resources */
> -	if (update_cpus_node(fdt))
> -		pr_err("Failed to update crash FDT");
> -
> -	/* The crash image is now valid once again */
> -	xchg(&kexec_crash_image, image);
> -}

[Severity: Low]
Does removing update_crash_fdt() leave update_cpus_node() compiled as dead
code when CONFIG_CRASH_DUMP=3Dy and CONFIG_KEXEC_FILE=3Dn?

The only remaining caller of update_cpus_node() is setup_new_fdt_ppc64() in
arch/powerpc/kexec/file_load_64.c, which is only built under
CONFIG_KEXEC_FILE.  However, arch/powerpc/kexec/core_64.c and
arch/powerpc/include/asm/kexec.h still guard it with CONFIG_CRASH_DUMP.

In the same block, add_node_props() is also unused when CONFIG_KEXEC_FILE=
=3Dn
and CONFIG_CRASH_HOTPLUG=3Dn.  Guarding update_cpus_node() with
CONFIG_KEXEC_FILE and narrowing add_node_props() to CONFIG_KEXEC_FILE ||
CONFIG_CRASH_HOTPLUG would avoid compiling and declaring dead code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214042153.1520=
534-7-srikar@linux.ibm.com?part=3D4

