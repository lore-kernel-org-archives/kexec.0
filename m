Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF67606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 09:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wj4ZfXn9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=empq7iH4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zQVR6iB72toZ9D1j0Uh2Su1sRWNtbjfeQeI3lUOhsQ0=; b=wj4ZfXn9kOfPfs
	86pdHE11k4Okvi/8Hoi6GimreMyR+TnMp1mbu33z+BCZr6w5KICJB77dKhlg2DR+MNVWJgktL7uuK
	D0fJNq+lLHFUItCto3h8sXVBtVydDjsfDu968BxyKFOOxXqnP+XVblCFeO2KHLclZVeJmXlx/81kN
	8BVqVFhHneitEc1/YSU0pzLuPD+dYBlfrwaktIEGR9V33jgjkbFREq/8Tehe6OMXG8EG6VMac/vfP
	6pJWbYAp6p2C1UlOLaSxzjIPqgdkYdh+4/GgDLHuWToCvvaktKWsACclYQ9mhBwXsLy5pc5i/ktv0
	SXdgoR/YnfHLLH3pwh9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEHA-0000000BRuf-3rFb;
	Wed, 09 Dec 2026 09:47:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEGq-0000000BRrV-1IUc
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 09:47:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ADC584325E;
	Wed,  9 Dec 2026 09:47:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322CE1F0092B;
	Wed,  9 Dec 2026 09:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809651;
	bh=zQVR6iB72toZ9D1j0Uh2Su1sRWNtbjfeQeI3lUOhsQ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=empq7iH4CyDeQ/XSRhiREGxKkoCZt8FH0Oot1/Sc2TvyhaIMU2roK5noJkMOuokQ5
	 SBZrcA01O9dmz82EcWy/eW97wmudi0fexZ8aqANoIx/KtjUVSpmgGq3aOlKn5ju3vi
	 GF3EnLndwuat+aqDTUkxUsH8xSX1WLhfMjbZsZTnuG8jSMyP/CQ4D5w0IAO26Hqm6K
	 CEi9T4sBpacHE0ta2u6CzxE96QgOG4+wOqjTEQudUsLrfyPl+e4Py9FCq4hRXMNv0p
	 9lgCbW4uySFCZOFyNmDa8PSlyWlJgNzDfPXaGReTc6GCZowQ9jGuxgR41TPRZyjd9/
	 i/jtOD7+AsWZQ==
Message-ID: <sashiko-outbox-258436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] powerpc/crash: Remove obsolete
 update_crash_fdt()
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>
Cc: "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Chris Down" <chris@chrisdown.name>, "Dave
 Young" <ruirui.yang@linux.dev>, "Hari Bathini" <hbathini@linux.ibm.com>, kexec@lists.infradead.org
In-Reply-To: <20261209092837.707973-11-srikar@linux.ibm.com>
References: <20261209092837.707973-7-srikar@linux.ibm.com>
 <20261209092837.707973-11-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:47:30 +0000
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
- [High] powerpc/pseries: duplicate crash stubs break !CONFIG_KEXEC_CORE
  build
--

commit acc626688736b29b548741d8f1c12d46f95cd040
Author: Srikar Dronamraju <srikar@linux.ibm.com>

powerpc/crash: Remove obsolete update_crash_fdt()

This commit removes the obsolete update_crash_fdt() and get_fdt_index()
helpers from arch/powerpc/kexec/crash.c and skips CPU hotplug events in
arch_crash_handle_hotplug_event(), relying on crash_update_fdt() during
DLPAR CPU hotplug instead.

> diff --git a/arch/powerpc/kexec/crash.c b/arch/powerpc/kexec/crash.c
> index 775895f310379..c965cbc619375 100644
> --- a/arch/powerpc/kexec/crash.c
> +++ b/arch/powerpc/kexec/crash.c

[ ... ]

> @@ -639,11 +577,12 @@ void arch_crash_handle_hotplug_event(struct kimage =
*image, void *arg)
> =20
>  	switch (image->hp_action) {
>  	case KEXEC_CRASH_HP_REMOVE_CPU:
> -		return;
> -
>  	case KEXEC_CRASH_HP_ADD_CPU:
> -		update_crash_fdt(image);
> -		break;
> +		/*
> +		 * /cpus device-tree nodes only change via DLPAR, which is
> +		 * handled directly by crash_update_fdt().
> +		 */
> +		return;

[Severity: High]
Does including both linux/kexec.h and linux/crash_core.h in
arch/powerpc/platforms/pseries/hotplug-cpu.c break builds when
CONFIG_KEXEC_CORE is disabled?

Earlier in this series, commit "powerpc/pseries: Update crash FDT on DLPAR
CPU add/remove" added both headers to hotplug-cpu.c.  That file is built
whenever CONFIG_PPC_PSERIES=3Dy (which selects CONFIG_HOTPLUG_CPU), even wh=
en
CONFIG_KEXEC_CORE=3Dn.

With CONFIG_KEXEC_CORE=3Dn, linux/kexec.h does not include linux/crash_core=
.h
and instead defines static inline stubs for __crash_kexec(), crash_kexec(),
kexec_should_crash(), kexec_crash_loaded(), and crash_update_fdt().

Including linux/crash_core.h right after redefines all five static inline
functions under !CONFIG_CRASH_DUMP and !CONFIG_CRASH_HOTPLUG, causing a
build failure.

Dropping the redundant linux/crash_core.h include from hotplug-cpu.c avoids
the conflict, since linux/kexec.h already includes it when
CONFIG_KEXEC_CORE=3Dy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209092837.7079=
73-7-srikar@linux.ibm.com?part=3D4

