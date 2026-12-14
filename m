Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEEF606A334
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 04:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cPErbO1j;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtZVCPPN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yCfq/lVFWgiZL4C1V1EKleHTV1J9DkmsnK9ItyM6lzM=; b=cPErbO1jpoQnIJ
	jC6WaR8bYdl+k9X7M/dpzodRc6ORSDlh/BNhI0KnjAkYCEKpJFkI/Tt/lAYxOgaho638gYD8zMAYw
	9tpinsuENvjJKKlbDGps3Seee2HlMlWpWa6Gxtwl/pRWq46YkQA7bHPxSRecsVBozK+uqMoYqrvGi
	SqtMrXJigbakFATNsDABRZK3gJrtEABvvvPDiTYe5lDi9ZNj9XGkIGme7EYo4PmGQMXMsGYehE5sD
	cDFWMV0sj6LPu5oWyPdazx7QNJNPa5Y6YSe9G7PJdq6Y4nK1oevDwxGsqnVxhTo4kZZmew5f+FGLi
	l4OxtoZuUcPmQWGP3u7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxl0-00000006CjA-2MXb;
	Mon, 14 Dec 2026 04:33:50 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxl0-00000006Cj3-04fl
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 04:33:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B3F80404FD;
	Mon, 14 Dec 2026 04:33:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29FA51F01566;
	Mon, 14 Dec 2026 04:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222829;
	bh=yCfq/lVFWgiZL4C1V1EKleHTV1J9DkmsnK9ItyM6lzM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EtZVCPPNQ8yUsLEPGmb15R7Y66CmH+QvUnHfC62kI+y7DlD4/I/57pMJdpIlOlReu
	 1tAE/mrLgNm7LGYR4YK0QH63CHxowJ+jhbyltbbfn3Tm3SLKyFmKfRPJKaOlkv8aRf
	 XjJPqna+ceqkTB1m3yLQ2pJhARybGir8NIEQhqTa/6chDlv6KIMmxRkL6i8wX+kZl5
	 q97f3BFX6cpK2K4fJbINvtVVaEMILdAPy6ZPvYDS9y7gKw6N6hLNgNt3BSIBtYZHyj
	 MuxjlkehUc0xFdyUD8z0LBbVuc3zNzic5vWcWWLsC7YOWYhlLa4zzIYFVT55mQbfgI
	 Qm4RMnBfdDh0g==
Message-ID: <sashiko-outbox-267801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] powerpc/pseries: Update crash FDT on DLPAR CPU
 add/remove
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>
Cc: "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Chris Down" <chris@chrisdown.name>, "Dave
 Young" <ruirui.yang@linux.dev>, "Hari Bathini" <hbathini@linux.ibm.com>, kexec@lists.infradead.org
In-Reply-To: <20261214042153.1520534-10-srikar@linux.ibm.com>
References: <20261214042153.1520534-7-srikar@linux.ibm.com>
 <20261214042153.1520534-10-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 04:33:48 +0000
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
- [Low] powerpc/pseries: cpu_add_remove_lock held across
  crash_update_hotplug()
--

commit 2d10e00229c964577e6d9626d1697e26de1f5350
Author: Srikar Dronamraju <srikar@linux.ibm.com>

powerpc/pseries: Update crash FDT on DLPAR CPU add/remove

This commit calls crash_update_hotplug() from pseries_add_processor() and
pseries_remove_processor() so the crash FDT is updated when CPU cores are
added to or removed from the partition via DLPAR.

> diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/=
platforms/pseries/hotplug-cpu.c
> index 9c23d234b4e1f..4164d5c7102b5 100644
> --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
> +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c

[ ... ]

> @@ -281,6 +284,9 @@ static int pseries_add_processor(struct device_node *=
np)
>  	}
> =20
>  out:
> +	if (!rc)
> +		crash_update_hotplug(ppc_crash_update_fdt, &arg);
> +
>  	cpu_maps_update_done();
>  	free_cpumask_var(cpu_mask);
>  	return rc;

[ ... ]

> @@ -320,6 +327,8 @@ static void pseries_remove_processor(struct device_no=
de *np)
>  			printk(KERN_WARNING "Could not find cpu to remove "
>  			       "with physical id 0x%x\n", thread);
>  	}
> +	crash_update_hotplug(ppc_crash_update_fdt, &arg);
> +
>  	cpu_maps_update_done();
>  }

[Severity: Low]
Does crash_update_hotplug() need to be called while cpu_add_remove_lock is
held?

Both pseries_add_processor() and pseries_remove_processor() call it before
cpu_maps_update_done().  crash_update_hotplug() waits on __crash_hotplug_lo=
ck
and can sleep up to 100 times with fsleep(1000) when kexec_trylock() is
contended (for example during a concurrent kexec_load).

Holding cpu_add_remove_lock across that stalls concurrent CPU hotplug
operations such as cpu_up() and cpu_down().  ppc_crash_update_fdt() only us=
es
fdt_arg->dn and kexec_crash_image, so moving crash_update_hotplug() after
cpu_maps_update_done() in both functions avoids holding the lock across it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214042153.1520=
534-7-srikar@linux.ibm.com?part=3D3

