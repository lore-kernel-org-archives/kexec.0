Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C563606A324
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 11:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UqnJLEx/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFJYr8kC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5KHJIYXbeBpIRIkHFZYgwNpwuoWlMXZStnbX+oH27jo=; b=UqnJLEx/6XOxvu
	NJfuNyG4CCYk+np4KTzZE45JIjcJ8rSn8cnYw1mrKeIBtmNZCztDHn2GvStCWQ8ybFMoDSe12YVBj
	l2l89RcqjdCzIShec8exywpj8gdW3ZwOHDs0nyLa2pDrxkiMGmZURHObEqKQAB8ND74xObQp+FAnA
	LdR8ukZSctKnWQCr4epGWyRsSvrKqDATBWGouS/cteoxYkYMxlZ0s9152w6odLKfBAMkTRBy1X45C
	lCoNVp3KWQB81mIpQivhMb3KtxILQi+VXZfcRd8PMUUv07qu8+1vxbNddg41TIpyGAWmOf5sq8Rjx
	v+7zeTEuq56DHtrAMYmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghH8-0000000F0rH-44dT;
	Thu, 24 Dec 2026 11:46:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghH7-0000000F0qk-3Ylr
	for kexec@lists.infradead.org;
	Thu, 24 Dec 2026 11:46:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1BE9361200;
	Thu, 24 Dec 2026 11:46:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9DE61F000E8;
	Thu, 24 Dec 2026 11:46:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112784;
	bh=5KHJIYXbeBpIRIkHFZYgwNpwuoWlMXZStnbX+oH27jo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=gFJYr8kC2e0g4jvPlwx/4+o9+wtikZBhLIXu/KUf0QXLWTQf25G4gqYIfkZZV97dS
	 mFPY1+LEv4wI42iuSH/vzrZaJzZvizIbxfPtHrE7TjuZTez+ojIgnpXJNNPM6sdioX
	 KBWN5lAWFyFVaYl0MU+mzhhhHL9Hmnle08t/0tpNUVyIoX/xrcxEfNxlBrp2PeyQgb
	 2Ca+f4E3acqsUzgkn+X4/VP+kg7c9A9Podb/HztasSXWZRy1nDcSTqOjUPK7v+wBqn
	 7Sr65skNcoJIEK5Le8pIvlxBxuX9fnJP+F6KDkOAQ+Hxzp/QnWS2w/OU0+ahmhUplJ
	 NK8yrFC955SfA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 11/18] mm/shmem_luo: Retrieve tmpfs files into a
 file created by userspace
From: Mike Rapoport <rppt@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>
In-Reply-To: <20261123233924.3970932-12-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-12-dmatlack@google.com>
Date: Thu, 24 Dec 2026 13:45:59 +0200
Message-Id: <179811275980.3033804.7552870868650191181.b4-review@b4>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

> Add support for retrieving files that were preserved from a tmpfs mount
> by restoring them into a file that userspace created on a tmpfs mount.
> Add struct liveupdate_shmem_retrieve_arg, which userspace passes as the
> retrieve argument of LIVEUPDATE_SESSION_RETRIEVE_FD with a file
> descriptor for that file, and record which files were on a tmpfs mount
> with a new SHMEM_LUO_FLAG_TMPFS flag in struct shmem_luo_ser. The next
> commit allows preserving tmpfs files.

I think it's better to start changelog with the problem description and
then explain how the proposed change solves it.

> The mount a tmpfs file was on doesn't exist in the new kernel, and the
> path, owner, mode, extended attributes and other metadata of the file
> are not preserved. Userspace knows what they should be, so let it create
> the file, e.g. with O_TMPFILE, and only restore the contents and size of
> the preserved file into it. Userspace can then link the file at the path
> it wants. Like for any other retrieve, LIVEUPDATE_SESSION_RETRIEVE_FD
> returns a new file descriptor for the file.
> 
> This also fixes a bug: shmem_luo_can_preserve() is meant to only accept
> memfds, but it only checks that the file has no links, so it accepts
> unlinked tmpfs files by mistake. They are then retrieved as memfds,
> which moves them off their mount and out from under the size limit and
> quotas of the mount. Retrieving such a file without an argument now
> fails with -EINVAL if it was preserved by a kernel with this commit. The
> new flag uses an existing field that is zero otherwise, so an older
> kernel that this kernel live updates to ignores it, and still retrieves
> tmpfs files as memfds.

This is buried in the third paragraph. Can it be a separate fix at the
beginning of the series, with a Fixes: tag, that makes
shmem_luo_can_preserve() reject files that are not on the internal shmem
mount? Then patch 12 can enable tmpfs files and there is no need to explain
the bug here. If you prefer to keep the fix in this patch, please move it
closer to the top.

> 
> The target must be an empty regular file on a tmpfs mount, opened for
> writing. Like the preserved file, it must be on a tmpfs mount, so that
> memfds stay memfds and tmpfs files stay tmpfs files. Files on tmpfs
> mounts always have exactly F_SEAL_SEAL, so there are no seals to
> restore. The file position isn't restored either, since the open file
> belongs to userspace.
> 
> A preserved file with unknown flags or seals, or a tmpfs file with
> seals other than F_SEAL_SEAL, can't be restored, so fail its retrieve
> permanently.
> 
> Fill the target like a write does: with write access to the superblock
> and the inode lock held, calling file_modified() before and
> fsnotify_modify() after. Add the folios while i_size is still 0, and set
> i_size last. Reads, page faults and memfd_pin_folios() don't look past
> i_size, so they don't see the folios until the file is complete, and if
> adding them fails, the folios can be removed again to leave the target
> empty. Like fallocate(), raise fallocend while adding the folios, so
> that splitting a large folio doesn't drop its pages past i_size.

This paragraph retells the code, and the comments in
shmem_luo_retrieve_into() already explain the locking, i_size and
fallocend.  Please drop it.

> 
> Userspace must not use the target until the retrieve returns. For
> example, MADV_COLLAPSE on a mapping of the target could change its page
> cache while the folios are added, and make the restore fail. Document
> that, instead of trying to reject every such use. Userspace that creates
> the target with O_TMPFILE controls who can access it.
> 
> Claim the target with liveupdate_claim_file() before modifying it, so
> that a file that LUO already manages is rejected, e.g. a file that is
> preserved in an outgoing session and whose size is frozen.
> 
> Like the other failures before the folios are restored, problems with
> the argument and the target can be retried.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  Documentation/mm/shmem_preservation.rst |  12 +-
>  include/linux/kho/abi/shmem.h           |  22 ++-
>  include/uapi/linux/liveupdate.h         |  48 +++++++
>  kernel/liveupdate/Kconfig               |   6 +-
>  mm/internal.h                           |   1 +
>  mm/shmem.c                              |   9 ++
>  mm/shmem_luo.c                          | 178 ++++++++++++++++++++++--
>  7 files changed, 247 insertions(+), 29 deletions(-)
>
> diff --git a/Documentation/mm/shmem_preservation.rst b/Documentation/mm/shmem_preservation.rst
> index e79bf8afaa9e2..193c044ca6375 100644
> --- a/Documentation/mm/shmem_preservation.rst
> +++ b/Documentation/mm/shmem_preservation.rst
> @@ -1,14 +1,14 @@
>  .. SPDX-License-Identifier: GPL-2.0-or-later
>  
> -==========================
> -Memfd Preservation via LUO
> -==========================
> +====================================
> +Memfd and Tmpfs Preservation via LUO
> +====================================
>  
>  .. kernel-doc:: mm/shmem_luo.c
> -   :doc: Memfd Preservation via LUO
> +   :doc: Memfd and Tmpfs Preservation via LUO
>  
> -Memfd Preservation ABI
> -======================
> +Memfd and Tmpfs Preservation ABI
> +================================
>  
>  .. kernel-doc:: include/linux/kho/abi/shmem.h
>     :doc: shmem Live Update ABI
> diff --git a/include/linux/kho/abi/shmem.h b/include/linux/kho/abi/shmem.h
> index b61687e358a22..30fac9a9234bc 100644
> --- a/include/linux/kho/abi/shmem.h
> +++ b/include/linux/kho/abi/shmem.h
> @@ -18,8 +18,8 @@
>   * DOC: shmem Live Update ABI
>   *
>   * The shmem file handler, which preserves memfds created without
> - * ``MFD_HUGETLB``, uses the ABI defined below for preserving their state across
> - * a kexec reboot using the LUO.
> + * ``MFD_HUGETLB`` and tmpfs files, uses the ABI defined below for preserving
> + * their state across a kexec reboot using the LUO.
>   *
>   * The state is serialized into a packed structure `struct shmem_luo_ser`
>   * which is handed over to the next kernel via the KHO mechanism.
> @@ -69,12 +69,24 @@ struct shmem_luo_folio_ser {
>  			     F_SEAL_EXEC)
>  
>  /**
> - * struct shmem_luo_ser - Main serialization structure for a memfd.
> + * SHMEM_LUO_FLAG_TMPFS - The file was on a tmpfs mount.
> + *
> + * Set for files on a user-visible tmpfs mount. Such files can only be retrieved
> + * into a file on a tmpfs mount, and never as a memfd.
> + */
> +#define SHMEM_LUO_FLAG_TMPFS		BIT(0)
> +
> +/* The set of flags this version supports. */
> +#define SHMEM_LUO_ALL_FLAGS		SHMEM_LUO_FLAG_TMPFS
> +
> +/**
> + * struct shmem_luo_ser - Serialized state of a shmem file.
>   * @pos:       The file's current position (f_pos).
>   * @size:      The total size of the file in bytes (i_size).
> - * @seals:     The seals present on the memfd. The seals are uABI so it is safe
> + * @seals:     The seals of the file. The seals are uABI so it is safe
>   *             to directly use them in the ABI.
> - * @flags:     Flags for the file. Unused flag bits must be set to 0.
> + * @flags:     Flags for the file (SHMEM_LUO_FLAG_*). Unused flag bits must be
> + *             set to 0.
>   * @nr_folios: Number of folios in the folios array.
>   * @folios:    KHO vmalloc descriptor pointing to the array of
>   *             struct shmem_luo_folio_ser.
> diff --git a/include/uapi/linux/liveupdate.h b/include/uapi/linux/liveupdate.h
> index 38ba1cf23d2ca..5ebd62e0d294a 100644
> --- a/include/uapi/linux/liveupdate.h
> +++ b/include/uapi/linux/liveupdate.h
> @@ -252,4 +252,52 @@ struct liveupdate_session_get_name {
>  #define LIVEUPDATE_SESSION_GET_NAME					\
>  	_IO(LIVEUPDATE_IOCTL_TYPE, LIVEUPDATE_CMD_SESSION_GET_NAME)
>  
> +/**
> + * struct liveupdate_shmem_retrieve_arg - Argument to retrieve a tmpfs file
> + * @size: Input; sizeof(struct liveupdate_shmem_retrieve_arg)
> + * @fd:   Input; The file to restore the preserved file into.
> + *
> + * Passed via &struct liveupdate_session_retrieve_fd.arg to retrieve a file that
> + * was preserved from a tmpfs mount. Such files can only be retrieved with this
> + * argument, and memfds can only be retrieved without it. Otherwise, the
> + * retrieve fails with -EINVAL.
> + *
> + * The kernel restores the contents and size of the preserved file into @fd,
> + * which must be an empty regular file on a tmpfs mount, opened for writing, and
> + * returns a new file descriptor for the same open file as @fd in &struct
> + * liveupdate_session_retrieve_fd.fd. Userspace creates the file, and its path,
> + * owner, mode and file status flags are left unchanged. To keep anyone from
> + * accessing the file before it is complete, userspace can create it with
> + * O_TMPFILE and link it with linkat() after the retrieve. The blocks of the
> + * file are charged to the mount of @fd, and its memory to the memory cgroup of
> + * the caller.
> + *
> + * Userspace must not use the file, e.g. map it, until the retrieve returns.
> + * Otherwise, the retrieve can fail permanently.
> + *
> + * LUO keeps a reference to the file until the session is finished. Since the
> + * file is open for writing, it can't be executed until then (execve() fails
> + * with -ETXTBSY).
> + *
> + * The following errors can be retried, e.g. with another file:
> + *
> + * - EBADF: @fd is not a file descriptor opened for writing.
> + * - EINVAL: @fd is not an empty regular file on a tmpfs mount.
> + * - EPERM: @fd is immutable.
> + * - EBUSY: LUO already manages @fd, e.g. because it is preserved in an
> + *   outgoing session.
> + *
> + * The following errors happen while restoring the contents, or because this
> + * kernel can't restore the preserved file. They are permanent, and retrieving
> + * the token again returns the same error. @fd is left empty.
> + *
> + * - ENOMEM: Out of memory.
> + * - ENOSPC: The contents don't fit on the mount of @fd.
> + * - EOPNOTSUPP, EINVAL: This kernel can't restore the preserved file.

My review bot notes:

EINVAL is listed both as retryable (bad @fd) and permanent (this kernel
can't restore the file), and it is also what a missing or unexpected
argument returns, which is retryable. Userspace can't tell from errno
alone whether to retry. Maybe use a distinct errno for one of these
cases?

-- 
Sincerely yours,
Mike.


