Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24086606A31D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 06:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wjvOUU2E;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSFoNhaH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aNDMg1A/mRhiadPGF00vo0jEz5uCw7uU9eYEKciB2sY=; b=wjvOUU2EPkFCnS
	kz3YorqwilHg0dZ7M4vMQRjcUROL8hLNb5oHqHJTJ35DpCjug7D9+HyUC5jn8UazUM5kIdfTwSrgk
	MkYq94jb2JrMyp/BS75yNTQE9x3AL7VovO6ekd5Ng2S4Ig4QriC2DqeK4iY7y+SnbDD2nXDTetSsc
	pPxCSads7rbgGd83J5e5TJKf8rDe8lbsjYEgZdxrmzZWBrOWfeIW/2bStyL3j0sZkFMDE8ZfbPl1u
	QpQWC4evaxOaEMo/BZNKxyJVfGMIVmC3UAg1MedP7xm876e4xYFXxM1gCJcM95nky0+E4dxViSGT4
	YUFZp57MggI5TTIBfaTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xap7y-00000008Lyi-2bGa;
	Tue, 08 Dec 2026 06:56:42 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xap7t-00000008Lyc-2hOd
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 06:56:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E021B60120;
	Tue,  8 Dec 2026 06:56:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DEA61F00936;
	Tue,  8 Dec 2026 06:56:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712996;
	bh=aNDMg1A/mRhiadPGF00vo0jEz5uCw7uU9eYEKciB2sY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TSFoNhaHHrMztcsszrbBoagkKYH0Si2HvdzTpFVMFRYYH8T96qJvWIgGbOIU3vcHq
	 yPTaqROzC2QN7351JSEGMnp69KztJH6sYjKVd+YhheLqRMt/HRIpu0dvKBUGto3cZK
	 /KaTn3Vwpq/gvvamyAWkxN5+YNJrXTvcJtjfQqMFO+8P1a5vGG0oR4jFyGEqu/P0sd
	 gYF4cKl4m/9RnLahB37MgcjOSPGPrvt6Jhz96Df/iTmbobMn/v5pK7lL3j/ERhpdn5
	 W6KRtP05S/OaCwNPx8d+Kms1i7tMyy7nm7zK/WvoqCDmrchyTlC4m8YIR2G8rXwG3I
	 epa/P26wLVGGQ==
Message-ID: <sashiko-outbox-255895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] powerpc/kexec: Avoid reversing /cpus nodes in
 update_cpus_node()
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>, "Hari
 Bathini" <hbathini@linux.ibm.com>, "Sourabh Jain" <sourabhjain@linux.ibm.com>
Cc: "Dave Young" <ruirui.yang@linux.dev>, kexec@lists.infradead.org
In-Reply-To: <20261208062522.536576-12-srikar@linux.ibm.com>
References: <20261208062522.536576-7-srikar@linux.ibm.com>
 <20261208062522.536576-12-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:56:35 +0000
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] powerpc/kexec: race between update_cpus_node() and DLPAR
  crash_update_fdt()
--

commit cd571a6875fd716aaea5fddc1ddfb88c0e7058dc
Author: Srikar Dronamraju <srikar@linux.ibm.com>

powerpc/kexec: Avoid reversing /cpus nodes in update_cpus_node()

This commit moves add_cpu_node_fdt() out of CONFIG_CRASH_HOTPLUG and
reworks update_cpus_node() to collect live /cpus nodes, sort them in
descending hardware CPU ID order, and insert them into the FDT so
fdt_add_subnode() leaves them in ascending order.

> diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
> index f3e5beccb1ee9..501a8a39c64d5 100644
> --- a/arch/powerpc/kexec/core_64.c
> +++ b/arch/powerpc/kexec/core_64.c
[ ... ]
> @@ -532,75 +605,57 @@ int update_cpus_node(void *fdt)
[ ... ]
> +	i =3D 0;
> +	for_each_child_of_node(cpus_node, dn) {
> +		if (!of_node_is_type(dn, "cpu"))
> +			continue;
> =20
> -	node_offset =3D fdt_add_subnode(fdt, cpus_offset, name);
> -	if (node_offset < 0) {
> -		pr_err("Unable to add %s subnode: %s\n", name,
> -		       fdt_strerror(node_offset));
> -		return node_offset;
> +		if (i >=3D nr_cpus) {
> +			of_node_put(dn);
> +			while (i > 0)
> +				of_node_put(cpu_nodes[--i]);
> +			kfree(cpu_nodes);
> +			goto retry;
> +		}
> +		cpu_nodes[i++] =3D of_node_get(dn);
>  	}
> +	/* Update nr_cpus in case nodes were detached between the two walks */
> +	nr_cpus =3D i;
> =20
> -	ret =3D add_node_props(fdt, node_offset, dn);
> -	if (ret < 0) {
> -		pr_err("Unable to add properties to %s: %s\n", name,
> -		       fdt_strerror(ret));
> -		fdt_del_node(fdt, node_offset);
> +	/*
> +	 * Sort in descending hardware CPU ID order so fdt_add_subnode()
> +	 * inserts them into the FDT in ascending order, even after DLPAR
> +	 * add/remove operations have reordered of_root's child list.
> +	 */
> +	sort(cpu_nodes, nr_cpus, sizeof(*cpu_nodes), cpu_node_cmp, NULL);
> +	for (i =3D 0; i < nr_cpus; i++) {
> +		ret =3D add_cpu_node_fdt(cpu_nodes[i], fdt);
> +		if (ret < 0)
> +			break;
>  	}

[Severity: Medium]
Can update_cpus_node() race with DLPAR CPU hotplug and leave
kexec_crash_image with a permanently stale FDT?

kexec_file_load() holds __kexec_lock across update_cpus_node() without
taking crash_hotplug_lock() or device_hotplug_lock, while
crash_update_fdt() assumes kexec_file_load() serializes on
crash_hotplug_lock() and drops the FDT update when kexec_trylock() fails:

CPU0                            CPU1
kexec_file_load()
  kexec_trylock()
  ...
  update_cpus_node()
    cpu_nodes[i++] =3D of_node_get(X)
                                dlpar_cpu_remove()
                                  __of_detach_node(X)
                                  pseries_remove_processor(X)
                                    crash_update_fdt()
                                      crash_hotplug_lock()
                                      kexec_trylock()  <-- drops update
    add_cpu_node_fdt(X, fdt)  <-- inserts detached CPU X
  publish kexec_crash_image

In the reverse case, a DLPAR CPU add after the /cpus walk fails
kexec_trylock() in crash_update_fdt(), leaving the crash FDT permanently
missing the new CPU so a subsequent panic on that CPU can fail to boot
the capture kernel.

In addition, of_get_next_child() only holds devtree_lock per step and
__of_detach_node() leaves sibling pointers intact, so detaching adjacent
/cpus children during the unlocked walks can follow sibling into a
detached node (or freed memory on a failed dlpar_cpu_add()).

Serializing kexec_file_load() against DLPAR hotplug (for example via
crash_hotplug_lock() or device_hotplug_lock) would close both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208062522.5365=
76-7-srikar@linux.ibm.com?part=3D5

