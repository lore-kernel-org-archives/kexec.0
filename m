Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409E1606A31A
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 12:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MS+dOWkV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENs6ouY7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EsRHb0fRocxBZiQBiB5RG6auefukLHlm9j4InTniV0A=; b=MS+dOWkV5YGG3G
	stjUTAXXYAwx/EZsK4XsDJxwLN3WMm5SYDrnRFzaWzeO/tQuFAagAkth1kG0ZOoscbHu9uF6fEg/n
	sT1j35nkGO3ForsoNI449xrlXtBoFywGFUG+mehE8OY18LkjSeeLzeC3pENA6gwbz0RApLzoOGckb
	2owtwRUYHznSBFMK6bPw1IkhLyNOkS5SHRYb6LhMjh4TWCPlnRKvQCT/31Q73d8brMBPBlqcV/qlA
	iYGUKVnYdVbwnOWO58JS+B5znvnj1U9ky95wriUmBevJEfnQQmIy6oYViTQhWFGCgvgBN9vwouChx
	HjxC3j+duLLmH6OXg3hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGOC-00000006CEW-2DyY;
	Sun, 20 Dec 2026 12:51:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGOA-00000006CEI-3RfV
	for kexec@lists.infradead.org;
	Sun, 20 Dec 2026 12:51:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CF67E605EE;
	Sun, 20 Dec 2026 12:51:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C7831F000D9;
	Sun, 20 Dec 2026 12:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797771105;
	bh=EsRHb0fRocxBZiQBiB5RG6auefukLHlm9j4InTniV0A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ENs6ouY7fL70dbnREDx64+PFW7/bsnmf0Er5qx+FzB1L8sTwSM177jYVmD5XY3N/h
	 2cL673e4sLSz/paQiqNHhPBDHHoFh/MH6dJcVS859PgffvjN37sBuZXV6dY8cdJ6nq
	 wqSuOO6LU/49rptXb4vGae/7p26CA8+YoA5zTeUgnjWyjx9VlO7h4koXjjNZNL/V/2
	 cMnSTQi1s804WTWEuDi/PDxpjM6yviMzZB9LLEiRjfkln+Wh/cQFvaaL9AemD6sspI
	 K5sqZJwMR8TVaO9G2a1QkIEZj3q/zQqRN6KfX9TiWV90IMoUggg2V3fBS3Pq8sZudv
	 rVD3UGdL8u8aQ==
Message-ID: <sashiko-outbox-280355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] crash_dump: clear keys_header on error to prevent
 UAF and leak
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>, bhe@redhat.com, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org
Cc: ruirui.yang@linux.dev, coxu@redhat.com, akpm@linux-foundation.org, kexec@lists.infradead.org
In-Reply-To: <20261220123643.5039-1-davemadmaxxx@gmail.com>
References: <20261220123643.5039-1-davemadmaxxx@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:51:44 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] crash_dump: nulling keys_header without clearing reuse causes
  NULL deref
- [Low] crash_dump: plaintext dm-crypt keys freed without
  kfree_sensitive()
- [Low] crash_dump: commit message misstates keys_header NULL fix on
  reuse path
--

commit 550436ba10f283d9a7f8d03b8590c04969acdc81
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

crash_dump: clear keys_header on error to prevent UAF and leak

This commit resets keys_header to NULL after freeing it when
kexec_add_buffer() fails in crash_load_dm_crypt_keys(), and frees and clears
keys_header on the error paths in build_keys_header().

> This leaves a dangling pointer that
> can trigger a double-free on a subsequent build_keys_header() call or a
> use-after-free if reuse is enabled and get_keys_from_kdump_reserved_memor=
y()
> copies into keys_header.

[Severity: Low]
Is the commit message accurate about preventing a use-after-free in
get_keys_from_kdump_reserved_memory()?

kexec_file_load() clears kexec_crash_image to NULL before calling
crash_load_dm_crypt_keys(), so after a failed kexec_add_buffer(), writing to
the configfs reuse attribute returns -EINVAL in config_keys_reuse_store() a=
nd
cannot reach get_keys_from_kdump_reserved_memory().

Even if get_keys_from_kdump_reserved_memory() were reached concurrently whi=
le
keys_header is NULL, it unconditionally calls memcpy() into keys_header
without checking for NULL, turning a use-after-free into a NULL pointer
dereference.

> diff --git a/kernel/crash_dump_dm_crypt.c b/kernel/crash_dump_dm_crypt.c
> index c685497cd470e..f8d3b504d43bb 100644
> --- a/kernel/crash_dump_dm_crypt.c
> +++ b/kernel/crash_dump_dm_crypt.c

[ ... ]

> @@ -397,13 +398,18 @@ static int build_keys_header(void)
>  		if (r !=3D 0) {
>  			kexec_dprintk("Failed to read key %s\n",
>  				      keys_header->keys[i].key_desc);
> -			return r;
> +			goto err_free;
>  		}
>  		i++;
>  		kexec_dprintk("Found key: %s\n", item->ci_name);
>  	}
> =20
>  	return 0;
> +
> +err_free:
> +	kvfree(keys_header);
> +	keys_header =3D NULL;
> +	return r;
>  }

[Severity: Low]
Should err_free use kfree_sensitive() instead of kvfree()?

keys_header is allocated with kzalloc() and populated with plaintext dm-cry=
pt
logon keys by read_key_from_user_keyring().  Freeing it with kvfree() here
(and on the kexec_add_buffer() error path in crash_load_dm_crypt_keys())
leaves plaintext key material uncleared in freed slab memory.

[ ... ]

> @@ -442,6 +448,7 @@ int crash_load_dm_crypt_keys(struct kimage *image)
>  	if (r) {
>  		pr_err("Failed to call kexec_add_buffer, ret=3D%d\n", r);
>  		kvfree((void *)kbuf.buffer);
> +		keys_header =3D NULL;
>  		return r;
>  	}
>  	image->dm_crypt_keys_addr =3D kbuf.mem;

[Severity: High]
Can clearing keys_header without resetting is_dm_key_reused cause a NULL
pointer dereference on the next kexec_file_load()?

When reuse is enabled and kexec_add_buffer() fails, keys_header becomes NULL
while is_dm_key_reused stays true.  Because kexec_file_load() already clear=
ed
kexec_crash_image, userspace cannot reset reuse via configfs since
config_keys_reuse_store() returns -EINVAL when kexec_crash_image is NULL.

On the next kexec_file_load(KEXEC_FILE_ON_CRASH), crash_load_dm_crypt_keys()
skips build_keys_header() and passes kbuf.buffer =3D NULL with a non-zero
kbuf.bufsz to kexec_add_buffer().  kexec_calculate_store_digests() or
kimage_load_crash_segment() then dereferences the NULL kbuf pointer.

Resetting is_dm_key_reused to false when clearing keys_header (or checking
!keys_header before skipping build_keys_header()) would avoid this
regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220123643.5039=
-1-davemadmaxxx@gmail.com?part=3D1

