Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8F6606A31D
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 04:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XgDSMj5s;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iREAvNTB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RCF7YIWptJFMdP9FMXwR4q5LUGcdWmEke7mHPUljVB8=; b=XgDSMj5sIqEGva
	PAwXTjfxwGDjJcmbgjmkhhkFW3Bm2hJKZNESngY6ta134wm/ZNRTwncT3SO6ziiUGbxtK6BQeA7zr
	vOn8+EwFYvjtZ1FUnO6D/LGZQEbdgzSkc3FF/1g19lZJm5yCUaHjT/AqcRPQTcWu4ASi225tFm2Uw
	lAL6++XROtNtne/pvvK1fKBXdBtlOJPCrYTBtYUM1asV3miPUGlefWKJ5guVl+qUoPbiKqTWA51ha
	2YKHQ6hbZsXNSSNocD7yJ5kcg/6jqIRmkVLfrSjccP3ISFfShDOpIvTJwNAMcmtW4bVpX7m4PbA7v
	da2q74ZZPot/QJKn+3vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ1M-00000001CGE-0jk4;
	Fri, 18 Dec 2026 04:56:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ1L-00000001CFw-15uo
	for kexec@lists.infradead.org;
	Fri, 18 Dec 2026 04:56:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3AB5B61195;
	Fri, 18 Dec 2026 04:56:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6805B1F000D9;
	Fri, 18 Dec 2026 04:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797569801;
	bh=RCF7YIWptJFMdP9FMXwR4q5LUGcdWmEke7mHPUljVB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iREAvNTBI6uEj9tfL6968bmPWuCqTgp6KXMAY8pAdg34yWeacSE0tE5VSRbZxCGhx
	 FkFHg295VXL7jzhOe9w+ifXhXNAefS6AB+kB276GJOxe/lOqxWD5CF3jtj6KszDuej
	 aM7xpa+eML32lkOkA5v9QJ5JzO3EGFffIwptvStRPG1ag72yqyNGjapLgIgAaWMpfb
	 qhMCboVtUXzo9Es+N+gpusUIbAWH6jIyqRq5/CpSrjioMZbAkM1s8DCsQvo+n0OJry
	 2hwcF4+Yc4VOB9RA6OOFcKJLqqr6P+CTuY9SL4Fmv85fK5I9bJrz8rxfGCOkJ3eVxM
	 f7r/lJOKo992g==
Message-ID: <sashiko-outbox-276743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/5] powerpc/kexec: Implement ppc_crash_update_fdt()
 with per-CPU FDT helpers
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>
Cc: "Anushree Mathur" <anushree.mathur@linux.ibm.com>, "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Shivang
 Upadhyay" <shivangu@linux.ibm.com>, "Jinjie Ruan" <ruanjinjie@huawei.com>, "Dave
 Young" <ruirui.yang@linux.dev>, "Hari Bathini" <hbathini@linux.ibm.com>, kexec@lists.infradead.org
In-Reply-To: <20261218044203.685330-9-srikar@linux.ibm.com>
References: <20261218044203.685330-7-srikar@linux.ibm.com>
 <20261218044203.685330-9-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:56:39 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] powerpc/kexec: add/remove_cpu_node_fdt() kernel-doc contradicts
  return domain
--

commit 20ae21aa18aa390fe16160c5dfdad7a860c4c6a1
Author: Srikar Dronamraju <srikar@linux.ibm.com>

powerpc/kexec: Implement ppc_crash_update_fdt() with per-CPU FDT helpers

This commit adds add_cpu_node_fdt(), remove_cpu_node_fdt(), and
ppc_crash_update_fdt() to update individual CPU nodes in the crash
kernel's FDT during DLPAR CPU add and remove events.

> diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
> index 58c13a59b93b5..7097e08e61a56 100644
> --- a/arch/powerpc/kexec/core_64.c
> +++ b/arch/powerpc/kexec/core_64.c
> @@ -559,3 +559,151 @@ int update_cpus_node(void *fdt)
>  	return ret;
>  }
>  #endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_DUMP */
> +
> +#ifdef CONFIG_CRASH_HOTPLUG
> +/**
> + * add_cpu_node_fdt - Add the node of a CPU to the /cpus node of the FDT.
> + * @dn:		      Device node associated with the CPU core.
> + * @fdt:	      Flattened device tree to update.
> + *
> + * Returns 0 on success (or if already present), negative errno on error.
> + */
> +static int add_cpu_node_fdt(struct device_node *dn, void *fdt)
> +{
> +	const char *name =3D kbasename(dn->full_name);
> +	int cpus_offset, node_offset, ret;
> +
> +	cpus_offset =3D fdt_path_offset(fdt, "/cpus");
> +	if (cpus_offset < 0) {
> +		pr_err("Error reading /cpus node: %s\n", fdt_strerror(cpus_offset));
> +		return cpus_offset;
> +	}

[ ... ]

> +/**
> + * remove_cpu_node_fdt - Remove node of a CPU from the /cpus node of the=
 FDT.
> + * @dn:			 Device node associated with the CPU core.
> + * @fdt:		 Flattened device tree to update.
> + *
> + * Returns 0 on success (or if already absent), negative errno on error.
> + */
> +static int remove_cpu_node_fdt(struct device_node *dn, void *fdt)

[Severity: Low]
Should the kernel-doc for add_cpu_node_fdt() and remove_cpu_node_fdt()
document negative libfdt error codes instead of negative errno?

All error paths in both functions return negative FDT_ERR_* values from
libfdt (via fdt_path_offset(), fdt_subnode_offset(), fdt_add_subnode(),
fdt_del_node(), or add_node_props()), which are in a separate error
domain from Linux errno values and could mislead future callers checking
specific return codes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218044203.6853=
30-7-srikar@linux.ibm.com?part=3D2

