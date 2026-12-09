Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71100606A334
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 02:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CX3JhYqj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUH9PAMt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O06eKJgDZjTVcJzW4bkbapCBsf9wFvD5um78HNOQ0lQ=; b=CX3JhYqjXGdi3q
	wR3SX+q5539FRb0cnm/PdB/NBRGk8WgQxCAdnS7xYk2FF6r4/ct7bIkQcIqSDOHIb4CGTSR8Dh9Ys
	9Skz4OTzjnc4pILK18ZaARqSIoc0+/XxnsVuc7aGqJD6wfDK6HYlMK1RDOtIaD+2RBIZttK/nVaAU
	pGI/BuiM2F4Lse8cDeVr/riCI4751g8Tl6gARrBKd3Xp/kUaD/s/zuLkD7YrX3qBvGglOYSHtb5HH
	Oh4Uoq2NnXO2IIJfOBpDlAQLPM0RCJ/ZvE46fmUP6mu1VqWCtfq5MNhOpPLfkVrL6wn93lrqz7uj5
	i1PCV+ATyuT/wp/S8Eog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7mu-0000000Al9s-0eqI;
	Wed, 09 Dec 2026 02:52:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7ms-0000000Al9C-1lTc
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 02:52:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E8A640DDB;
	Wed,  9 Dec 2026 02:52:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD5311F0092B;
	Wed,  9 Dec 2026 02:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784730;
	bh=O06eKJgDZjTVcJzW4bkbapCBsf9wFvD5um78HNOQ0lQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IUH9PAMtvjcLVwI5WfCffxtICDFrh3NuIRv5Gok47bb65N+Ekp5bYuI6Xi0X7zpmu
	 xOZ6PIgSzXcfKlrKDZuywLmuafKWyEkbO+4VsVi5d8DcaNindqYHIi1yUgplQv7tCC
	 m9JK2+kWCYb1Ks9655LE3//VXRyWIiXOrNnOwr1t/RKl1xdfCpoi9LoqPW8uWjCWiO
	 R46QqGoFdxkimNjALYz4QRj+8+Eozwk2g/9lnk1fySsRZcZHYnVmxzb8cf0HlOPC6f
	 2+V6X55IqT2TyiasM2rYHrwjW97dkXSpVjBVAms4YeZxuWFNYZ8pBU0eI79etjLQBW
	 icEY4QJ0XRsdQ==
Message-ID: <sashiko-outbox-257916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 3/8] crash_core: serialize crash header preparation
 against hotplug
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-4-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-4-chenwandun1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:52:08 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crash_core: __crash_prepare_headers() called without
  device_hotplug_lock
- [Low] crash_core: __crash_prepare_headers() lacks locking and free
  documentation
--

commit ed0eac22aec96c9a6eef872304b9b2f3ae097ec2
Author: Wandun Chen <chenwandun@lixiang.com>

crash_core: serialize crash header preparation against hotplug

This commit splits crash_prepare_headers() into a locked wrapper taking
device_hotplug_lock and an unlocked __crash_prepare_headers() helper, and
updates the x86 and RISC-V hotplug handlers to call __crash_prepare_headers=
().

Link: https://sashiko.dev/#/message/20260806101002.1F84E1F000E9@smtp.kernel=
.org

[ ... ]

> diff --git a/arch/x86/kernel/crash.c b/arch/x86/kernel/crash.c
> index e6f23933a6df2..bef008a0cb226 100644
> --- a/arch/x86/kernel/crash.c
> +++ b/arch/x86/kernel/crash.c
> @@ -465,7 +465,7 @@ void arch_crash_handle_hotplug_event(struct kimage *i=
mage, void *arg)
>  	 * Create the new elfcorehdr reflecting the changes to CPU and/or
>  	 * memory resources.
>  	 */
> -	if (crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, N=
ULL)) {
> +	if (__crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz,=
 NULL)) {
>  		pr_err("unable to create new elfcorehdr");
>  		goto out;
>  	}

[Severity: Medium]
Can arch_crash_handle_hotplug_event() reach __crash_prepare_headers() witho=
ut
holding device_hotplug_lock?

On the first CPU hotplug event after a legacy kexec_load() crash kernel load
(image->file_mode =3D=3D 0 and image->elfcorehdr_updated =3D=3D false),
crash_cpuhp_online() and crash_cpuhp_offline() call
arch_crash_handle_hotplug_event().

Not all CPU hotplug callers hold device_hotplug_lock.  For example, loading
processor.ko runs acpi_processor_driver_init() ->
acpi_idle_rescan_dead_smt_siblings() -> arch_cpu_rescan_dead_smt_siblings()=
 ->
cpuhp_smt_enable() without it:

CPU0                                CPU1
acpi_processor_driver_init()        add_memory()
  ...                                 lock_device_hotplug()
  _cpu_up()                           __add_memory()
    crash_cpuhp_online()                register_memory_resource()
      arch_crash_handle_hotplug_event()
        __crash_prepare_headers()  <-- no device_hotplug_lock
          walk_system_ram_res()
                                        add_memory_resource()  (fails)
                                        release_memory_resource()

cpus_write_lock() in _cpu_up() does not prevent this race because
__add_memory() calls register_memory_resource() before mem_hotplug_begin()
(cpus_read_lock()) and release_memory_resource() after mem_hotplug_done(),
relying only on device_hotplug_lock.

As a result, a half-added or rolled-back System RAM resource can be baked i=
nto
the crash kernel elfcorehdr with no later MEM_OFFLINE event to remove it,
causing the kdump kernel to read unbacked physical memory from /proc/vmcore.

[ ... ]

> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index faa0f22dbb41d..43c0bb0ddc8f9 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c

[ ... ]

> @@ -344,8 +345,8 @@ int crash_exclude_core_ranges(struct crash_mem **cmem)
>  	return 0;
>  }
> =20
> -int crash_prepare_headers(int need_kernel_map, void **addr, unsigned lon=
g *sz,
> -			  unsigned long *nr_mem_ranges)
> +int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned l=
ong *sz,
> +			    unsigned long *nr_mem_ranges)
>  {
>  	unsigned int max_nr_ranges;
>  	struct crash_mem *cmem;

[Severity: Low]
Should __crash_prepare_headers() document its locking and ownership contrac=
t?

Now that __crash_prepare_headers() is exposed in include/linux/crash_core.h,
nothing documents that callers must hold device_hotplug_lock and free *addr
with vfree().  Because device_hotplug_lock is static to drivers/base/core.c,
__crash_prepare_headers() cannot enforce the lock with lockdep_assert_held(=
).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D3

