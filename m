Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCF3606A31D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 04:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qlT3BnkQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nW2ORJFN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AZiMMXC5l49cQnZJjO6ZXNbbwjHE2IydrZA89Otevf8=; b=qlT3BnkQ9etSws
	sSXEFFqGti+uQwK/ZaALfuFjKk8hyE5f51QIrHgYBx0hLSetfloNgMRvVS9C+1Ew2J+nkMr0f/gCk
	Z+3fVOWe+5SDJkTejG3hjZxMHx0TzaqQcmorn8wXkbG0Mt8DmNiJ2UjfFXodf8eIIMKMXluURY4Ca
	fQ1/0okySdPtIj6jvqNQ8pyfH7LHNNpdsBn3i7gokgSScVwzsLRZs3KZkMqrxwvH18c4wAtNVrUnf
	Vo0vYAen3DhtVdAVvdsmk+GfLKyAv35oGPTkjTO6VHlaD1c17fc+3mMXhr5OpukiDSqidYCF0CCMH
	I6NUEqVsIBZSq02rDm2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxkW-00000006CgH-1xAa;
	Mon, 14 Dec 2026 04:33:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxkV-00000006CfR-1EPS
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 04:33:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 61114605EC;
	Mon, 14 Dec 2026 04:33:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A96561F00936;
	Mon, 14 Dec 2026 04:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222798;
	bh=AZiMMXC5l49cQnZJjO6ZXNbbwjHE2IydrZA89Otevf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nW2ORJFN4PmKttw3Zm+0FTH+pX3b7s4PyWmxbf8OCJsssZ15iLchPmx8CsAWjM5oJ
	 howpdPjLvHyGqYvyGQxoULkhe9KNcgGu2COUyQBzPjcZElrzYcK5Kscsh4OSwAsA48
	 q0MOg4S9JyRV6Xl5+r19mMcH91ECpFho+ZsuLnq3cyWh88nynaRg+QPXyH/FlsFO/9
	 SBO+hS76Qf4DqjokmoxTz5Q+VUbELrXIG70BH2NJs4THl0niaGYOPM+eUcD0LLQVr5
	 qyl/RPPF3yt/lqeqfh59JFOt3eWEZWWMtKVRsXgWsv2fyX0ZOCJDTPAENJntQzMQIb
	 hIhJ+7EC4Ab3A==
Message-ID: <sashiko-outbox-267799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/5] powerpc/kexec: Implement ppc_crash_update_fdt()
 with per-CPU FDT helpers
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>
Cc: "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Chris Down" <chris@chrisdown.name>, "Dave
 Young" <ruirui.yang@linux.dev>, "Hari Bathini" <hbathini@linux.ibm.com>, kexec@lists.infradead.org
In-Reply-To: <20261214042153.1520534-9-srikar@linux.ibm.com>
References: <20261214042153.1520534-7-srikar@linux.ibm.com>
 <20261214042153.1520534-9-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 04:33:17 +0000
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
- [Low] powerpc/kexec: missing locking documentation for
  ppc_crash_update_fdt()
--

commit 5c9b592ff03e547b7e5d5a98bc9bc9c2edd81504
Author: Srikar Dronamraju <srikar@linux.ibm.com>

powerpc/kexec: Implement ppc_crash_update_fdt() with per-CPU FDT helpers

This commit adds add_cpu_node_fdt(), remove_cpu_node_fdt(), and
ppc_crash_update_fdt() to update a single CPU node in the loaded crash
kernel's FDT during DLPAR CPU add and remove events.

> diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
> index 58c13a59b93b5..ad0bb2b966d77 100644
> --- a/arch/powerpc/kexec/core_64.c
> +++ b/arch/powerpc/kexec/core_64.c

[ ... ]

> +/**
> + * ppc_crash_update_fdt - Update the FDT of the loaded crash kernel imag=
e on
> + *			   DLPAR CPU add or remove.
> + * @image:		   kimage structure of the loaded crash kernel.
> + * @arg:		   Pointer to struct ppc_crash_fdt_arg.
> + */
> +void ppc_crash_update_fdt(struct kimage *image, void *arg)
> +{
> +	struct ppc_crash_fdt_arg *fdt_arg =3D arg;
> +	int fdt_index;
> +	void *fdt;
> +
> +	if (!fdt_arg || !fdt_arg->dn)
> +		return;
> +
> +	fdt_index =3D get_fdt_index(image);
> +	if (fdt_index < 0) {
> +		pr_err("Unable to locate FDT segment in crash image\n");
> +		return;
> +	}
> +
> +	fdt =3D __va((void *)image->segment[fdt_index].mem);
> +
> +	/* Temporarily invalidate the crash image while FDT is updated */
> +	xchg(&kexec_crash_image, NULL);
> +
> +	if (fdt_arg->add)
> +		add_cpu_node_fdt(fdt_arg->dn, fdt);
> +	else
> +		remove_cpu_node_fdt(fdt_arg->dn, fdt);
> +
> +	/* The crash image is now valid once again */
> +	xchg(&kexec_crash_image, image);
> +}

[Severity: Low]
Should the kernel-doc for ppc_crash_update_fdt() document its locking
and caller preconditions?

This function is declared publicly in asm/kexec.h, writes directly to
the FDT segment in crashkernel memory, and swaps kexec_crash_image via
xchg().

Calling it outside crash_update_hotplug() -- without crash_hotplug_lock(),
kexec_trylock(), arch_kexec_unprotect_crashkres(), and verifying image
matches kexec_crash_image with hotplug_support set -- would write to
read-only crashkernel memory or corrupt kexec_crash_image.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214042153.1520=
534-7-srikar@linux.ibm.com?part=3D2

